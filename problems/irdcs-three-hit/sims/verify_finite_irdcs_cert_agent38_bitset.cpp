#include <algorithm>
#include <array>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <iterator>
#include <stdexcept>
#include <string>
#include <utility>
#include <vector>
using namespace std;

struct Row { int d, a, k; array<uint64_t,4> pointsMask{}; };
static vector<uint8_t> raw;
static size_t pos=16;
static uint64_t visited=0, expectedNodes=0;
static int n, words;
static vector<Row> rows;
static vector<vector<uint64_t>> byPoint, byModulus, incompatible;

static uint8_t get8() {
    if (pos>=raw.size()) throw runtime_error("EOF8");
    return raw[pos++];
}
static uint16_t get16() {
    if (pos+2>raw.size()) throw runtime_error("EOF16");
    uint16_t x=raw[pos] | (uint16_t(raw[pos+1])<<8);
    pos+=2;
    return x;
}
static int pop(const vector<uint64_t>& v) {
    int c=0;
    for (auto x:v) c+=__builtin_popcountll(x);
    return c;
}
static vector<uint64_t> intersect(const vector<uint64_t>& a,const vector<uint64_t>& b) {
    vector<uint64_t> r(words);
    for (int i=0;i<words;++i) r[i]=a[i]&b[i];
    return r;
}
static vector<uint64_t> subtract(const vector<uint64_t>& a,const vector<uint64_t>& b) {
    vector<uint64_t> r(words);
    for (int i=0;i<words;++i) r[i]=a[i]&~b[i];
    return r;
}
static bool coveredFull(const array<uint64_t,4>& c) {
    for (int i=0;i<4;++i) {
        uint64_t want=0;
        if (i*64<n) {
            int rem=n-i*64;
            want=rem>=64 ? ~0ULL : ((1ULL<<rem)-1);
        }
        if (c[i]!=want) return false;
    }
    return true;
}
static void visit(const array<uint64_t,4>& covered,const vector<uint64_t>& avail) {
    ++visited;
    uint8_t point=get8();
    uint16_t count=get16();
    if (coveredFull(covered)) throw runtime_error("completed cover leaf");

    int chosen=-1, best=1000000;
    vector<uint64_t> bestMask(words);
    for (int x=0;x<n;++x) {
        if ((covered[x/64]>>(x%64))&1) continue;
        auto cand=intersect(avail,byPoint[x]);
        int c=pop(cand);
        if (c<best) {
            best=c;
            chosen=x;
            bestMask=move(cand);
            if (c<=1) break;
        }
    }
    vector<int> ids;
    for (int w=0;w<words;++w) {
        uint64_t v=bestMask[w];
        while (v) {
            int b=__builtin_ctzll(v);
            ids.push_back(w*64+b);
            v&=v-1;
        }
    }
    ids.erase(remove_if(ids.begin(),ids.end(),[](int id){return id>=int(rows.size());}),ids.end());
    sort(ids.begin(),ids.end(),[](int i,int j) {
        const Row& a=rows[i]; const Row& b=rows[j];
        if (a.k!=b.k) return a.k>b.k;
        if (a.d!=b.d) return a.d<b.d;
        return a.a<b.a;
    });
    if (point!=chosen+1 || count!=ids.size())
        throw runtime_error("selected point/branch count mismatch");

    for (int id:ids) {
        if (get16()!=id) throw runtime_error("branch row mismatch");
        array<uint64_t,4> next=covered;
        for (int i=0;i<4;++i) next[i]|=rows[id].pointsMask[i];
        auto nextAvail=subtract(avail,incompatible[id]);
        visit(next,nextAvail);
    }
}

int main(int argc,char** argv) {
    try {
        if (argc!=2) throw runtime_error("usage: verify_irx_bitset file.irx");
        ifstream f(argv[1],ios::binary);
        if (!f) throw runtime_error("open failed");
        raw.assign(istreambuf_iterator<char>(f),{});
        if (raw.size()<16 || string(raw.begin(),raw.begin()+4)!="IRX1")
            throw runtime_error("bad header");
        n=raw[4] | (int(raw[5])<<8);
        if (n<1 || n>255) throw runtime_error("unsupported n");
        int rowCount=raw[6] | (int(raw[7])<<8);
        for (int i=0;i<8;++i) expectedNodes|=uint64_t(raw[8+i])<<(8*i);

        for (int d=2;d<=n;++d) for (int a=1;a<=d;++a) {
            Row r{}; r.d=d; r.a=a;
            for (int x=a;x<=n;x+=d) ++r.k;
            if (r.k<4 || r.k>9) continue;
            for (int x=a;x<=n;x+=d)
                r.pointsMask[(x-1)/64]|=1ULL<<((x-1)%64);
            rows.push_back(r);
        }
        if (int(rows.size())!=rowCount) throw runtime_error("row count mismatch");

        words=(rowCount+63)/64;
        byPoint.assign(n,vector<uint64_t>(words));
        byModulus.assign(n+1,vector<uint64_t>(words));
        for (int id=0;id<rowCount;++id) {
            const auto& r=rows[id];
            byModulus[r.d][id/64]|=1ULL<<(id%64);
            for (int x=0;x<n;++x)
                if ((r.pointsMask[x/64]>>(x%64))&1)
                    byPoint[x][id/64]|=1ULL<<(id%64);
        }
        incompatible.assign(rowCount,vector<uint64_t>(words));
        for (int id=0;id<rowCount;++id) {
            const auto& r=rows[id];
            for (int w=0;w<words;++w) incompatible[id][w]=byModulus[r.d][w];
            for (int x=0;x<n;++x) if ((r.pointsMask[x/64]>>(x%64))&1)
                for (int w=0;w<words;++w) incompatible[id][w]|=byPoint[x][w];
        }
        vector<uint64_t> avail(words,~0ULL);
        if (rowCount%64) avail.back()=(1ULL<<(rowCount%64))-1;
        array<uint64_t,4> covered{};
        visit(covered,avail);
        if (pos!=raw.size()) throw runtime_error("trailing bytes");
        if (visited!=expectedNodes) throw runtime_error("node count mismatch");
        cout<<n<<" PASS rows="<<rowCount<<" nodes="<<visited<<" bytes="<<raw.size()<<"\n";
    } catch (const exception& e) {
        cerr<<"FAIL: "<<e.what()<<"\n";
        return 1;
    }
    return 0;
}
