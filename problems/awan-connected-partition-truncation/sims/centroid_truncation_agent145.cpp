#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <functional>
#include <fstream>
#include <string>
#include <iostream>
#include <limits>
#include <numeric>
#include <stdexcept>
#include <unordered_map>
#include <utility>
#include <vector>
using namespace std;
using U=uint64_t;
constexpr int MAX=28;
constexpr U Q=0x9e3779b97f4a7c15ULL;
using Poly=array<U,MAX+1>;
struct RTree { int n; vector<int> ch; U code; Poly inc, all; };
vector<RTree> trees;
array<int,MAX+1> lo,hi;
U mix(U x){
    x^=x>>30; x*=0xbf58476d1ce4e5b9ULL;
    x^=x>>27; x*=0x94d049bb133111ebULL; return x^(x>>31);
}
struct Profiles { Poly prod{},sum{},all{}; };
Profiles profile(const vector<int>& ch,int limit){
    Profiles f; f.prod[0]=1; int degree=0;
    for(int id:ch){
        const auto& T=trees[id];
        int s=min(T.n,limit);
        for(int i=min(degree+s,limit);i>=1;--i){
            U z=0;
            for(int j=max(1,i-degree);j<=min(s,i);++j)
                z+=f.prod[i-j]*T.inc[j];
            f.prod[i]+=z;
        }
        degree=min(degree+s,limit);
        for(int j=1;j<=s;++j) f.sum[j]+=T.inc[j];
        for(int j=1;j<=min(T.n,limit+1);++j) f.all[j]+=T.all[j];
    }
    return f;
}
U encode(const vector<int>& ch){
    U a=1;
    for(int id:ch) a=(a<<(2*trees[id].n))|trees[id].code;
    return a<<1;
}
RTree mk(int n,const vector<int>& ch){
    auto f=profile(ch,n-1);
    RTree T{n,ch,encode(ch),{},{}};
    for(int r=1;r<=n;++r){
        T.inc[r]=f.prod[r-1]+(r==1?Q-1:0);
        T.all[r]=f.all[r]+f.prod[r-1]+(Q-1)*f.sum[r-1];
    }
    return T;
}
template<class F> void enumerate(int rem,int minid,int end,vector<int>& ch,F& visit){
    if(rem==0){visit(ch);return;}
    for(int i=minid;i<end;++i){
        int n=trees[i].n; if(n>rem)break;
        ch.push_back(i); enumerate(rem-n,i,end,ch,visit); ch.pop_back();
    }
}
void init(int m){
    vector<int> ch;
    for(int n=1;n<=m;++n){
        lo[n]=trees.size();int end=trees.size();
        auto visit=[&](const vector<int>& c){trees.push_back(mk(n,c));};
        enumerate(n-1,0,end,ch,visit);
        hi[n]=trees.size();
    }
}
U fingerprint(const vector<int>& ch,int t){
    // rank t determines the weighted leaf enumerator for connected
    // subtrees of order <= t+1. Singletons receive weight one.
    auto f=profile(ch,t);
    U h=0x123456789abcdef0ULL;
    for(int r=1;r<=t+1;++r){
        U z=f.all[r]+f.prod[r-1]+(Q-1)*f.sum[r-1];
        h=mix(h^z);
    }
    return h;
}
vector<vector<int>> decode(U code,int n){
    vector<vector<int>> ch(n);vector<int> st;
    int next=0;
    for(int j=2*n-1;j>=0;--j){
        if((code>>j)&1ULL){
            int v=next++;
            if(!st.empty())ch[st.back()].push_back(v);
            st.push_back(v);
        }else{assert(!st.empty());st.pop_back();}
    }
    assert(st.empty()&&next==n); return ch;
}
struct Exact{
    int n,rs,ks;
    U mask;
    vector<U> unit;
    vector<vector<int>> ch;
    using Map=unordered_map<U,U>;
    Exact(int n_,U code):n(n_),unit(n),ch(decode(code,n)){
        int j=0;
        for(int r=1;r<n;++r){
            unit[r]=1ULL<<j;
            int k=(n-1)/r;
            do{++j;k>>=1;}while(k);
        }
        rs=j;ks=j+5;
        assert(ks+5<=64&&n<32);
        mask=(1ULL<<rs)-1;
    }
    U key(U c,int root,int rank){ return c|(U(root)<<rs)|(U(rank)<<ks); }
    int rank(U k){return k>>ks;}
    int root(U k){return (k>>rs)&31ULL;}
    Map rec(int v){
        Map M{{key(0,1,0),1}};
        for(int w:ch[v]){
            Map N=rec(w),P;
            P.reserve(M.size()*2+N.size());
            for(auto [a,x]:M)for(auto [b,y]:N){
                int s=root(a),t=root(b),r=rank(a)+rank(b);
                U c=(a&mask)+(b&mask);
                P[key(c+unit[t-1],s,r)]+=x*y;
                P[key(c,s+t,r+1)]+=x*y;
            }
            M=move(P);
        }
        return M;
    }
    vector<pair<U,U>> run(){
        Map A=rec(0),B;U total=0;
        for(auto [k,v]:A){
            B[key((k&mask)+unit[root(k)-1],0,rank(k))]+=v;
            total+=v;
        }
        assert(total==(1ULL<<(n-1)));
        vector<pair<U,U>> res(B.begin(),B.end());sort(res.begin(),res.end());
        return res;
    }
};
int first_difference(const vector<pair<U,U>>& a,const vector<pair<U,U>>& b,int ks){
    size_t i=0,j=0;
    while(i<a.size()&&j<b.size()){
        if(a[i].first!=b[j].first)return int(min(a[i].first,b[j].first)>>ks);
        if(a[i].second!=b[j].second)return int(a[i].first>>ks);
        ++i;++j;
    }
    if(i<a.size())return a[i].first>>ks;
    if(j<b.size())return b[j].first>>ks;
    return 1000000; // CSF collision (infinite threshold)
}
using Row=pair<U,U>;
constexpr U counts[]={0,1,1,1,2,3,6,11,23,47,106,235,551,1301,3159,7741,19320,48629,123867,317955,823065,2144505,5623756,14828074,39299897,104636890,279793450,751065460,2023443032};
struct Stats {
    U trees=0,buckets=0,ambig=0,pairs=0,equal=0;
    int maximum=0;
    U witness1=0,witness2=0;
    array<U,MAX+1> hist{};
    void add(const Stats& a){
        trees+=a.trees;buckets+=a.buckets;ambig+=a.ambig;pairs+=a.pairs;equal+=a.equal;
        for(int j=0;j<=MAX;++j)hist[j]+=a.hist[j];
        if(a.maximum>maximum){maximum=a.maximum;witness1=a.witness1;witness2=a.witness2;}
    }
    void print(int n,const string& prefix="")const{
        cout<<prefix<<"n="<<n<<" trees="<<trees<<" ambiguous="<<ambig<<" buckets="<<buckets
            <<" candidate_pairs="<<pairs<<" equal_t0="<<equal<<" tau="<<maximum
            <<" witness_codes="<<witness1<<","<<witness2<<" hist=";
        for(int d=n/2;d<=n;++d)if(hist[d])cout<<d<<":"<<hist[d]<<",";
        cout<<endl;
    }
};
Stats analyze(vector<Row>& rows,int n){
    int t=n/2-1;
    sort(rows.begin(),rows.end());
    Stats S;S.trees=rows.size();
    for(size_t i=0,j;i<rows.size();i=j){
        j=i+1;while(j<rows.size()&&rows[j].first==rows[i].first)++j;
        if(j==i+1)continue;
        ++S.buckets;S.ambig+=j-i;
        vector<vector<Row>> sigs;
        int ks=-1;
        for(size_t k=i;k<j;++k){
            Exact E(n,rows[k].second);ks=E.ks;sigs.push_back(E.run());
        }
        for(size_t k=i;k<j;++k)for(size_t l=i;l<k;++l){
            ++S.pairs;
            int d=first_difference(sigs[k-i],sigs[l-i],ks);
            if(d<=t)continue;
            ++S.equal;
            if(d<1000000)++S.hist[d];else ++S.hist[n];
            if(d>S.maximum){S.maximum=d;S.witness1=rows[k].second;S.witness2=rows[l].second;}
        }
    }
    return S;
}
void census(int n){
    int t=n/2-1;
    vector<Row> rows;rows.reserve(counts[n]);
    vector<int> ch;
    auto visit=[&](const vector<int>& c){ rows.emplace_back(fingerprint(c,t),encode(c)); };
    enumerate(n-1,0,hi[(n-1)/2],ch,visit);
    if(n%2==0){
        int m=n/2;
        for(int i=lo[m];i<hi[m];++i)for(int j=i;j<hi[m];++j){
            ch=trees[i].ch;ch.push_back(j);visit(ch);
        }
    }
    assert(rows.size()==counts[n]);
    auto S=analyze(rows,n);assert(S.equal>0&&S.maximum>t);S.print(n);
}
// Optional disk-backed mode. Tasks fix the largest centroid-branch ID,
// or the smaller rooted half ID in the bicentroid case.
struct Task { int id;bool bi;U count; };
vector<Task> tasks(int n){
    vector<Task> v;array<U,MAX+1> dp{};dp[0]=1;
    for(int id=0;id<hi[(n-1)/2];++id){
        int s=trees[id].n;
        for(int j=s;j<n;++j)dp[j]+=dp[j-s];
        U c=dp[n-1-s];
        if(c)v.push_back({id,false,c});
    }
    if(n%2==0)for(int i=lo[n/2];i<hi[n/2];++i)
        v.push_back({i,true,U(hi[n/2]-i)});
    U total=0;for(auto t:v)total+=t.count;
    assert(total==counts[n]);return v;
}
struct Chunk{ size_t start,end;U count; };
vector<Chunk> chunks(const vector<Task>& v,U target){
    assert(target>0);
    vector<Chunk> c;
    size_t i=0;U count=0;
    for(size_t j=0;j<v.size();++j){
        if(count>0&&count+v[j].count>target){c.push_back({i,j,count});i=j;count=0;}
        count+=v[j].count;
    }
    if(count)c.push_back({i,v.size(),count});
    return c;
}
string name(const string& dir,int n,size_t i){
    return dir+"/trees"+to_string(n)+"_"+to_string(i)+".bin";
}
void writeu(ostream& out,U x){out.write(reinterpret_cast<const char*>(&x),8);}
U readu(istream& in){U x;in.read(reinterpret_cast<char*>(&x),8);if(!in)throw runtime_error("truncated file");return x;}
void emit(int n,const vector<Task>& v,const vector<Chunk>& c,size_t idx,const string& dir){
    if(idx>=c.size())throw runtime_error("bad chunk index");
    auto chunk=c[idx];
    vector<Row> rows;rows.reserve(chunk.count);
    int t=n/2-1;vector<int> ch;
    auto visit=[&](const vector<int>& kids){rows.emplace_back(fingerprint(kids,t),encode(kids));};
    for(size_t k=chunk.start;k<chunk.end;++k){
        auto job=v[k];size_t before=rows.size();int id=job.id;
        if(job.bi){
            for(int j=id;j<hi[n/2];++j){
                ch=trees[id].ch;ch.push_back(j);visit(ch);
            }
            ch.clear();
        }else{
            auto extend=[&](const vector<int>&){ch.push_back(id);visit(ch);ch.pop_back();};
            enumerate(n-1-trees[id].n,0,id+1,ch,extend);
        }
        assert(rows.size()-before==job.count);
    }
    assert(rows.size()==chunk.count);
    sort(rows.begin(),rows.end());
    ofstream out(name(dir,n,idx),ios::binary|ios::trunc);
    if(!out)throw runtime_error("cannot open output file");
    writeu(out,n);writeu(out,idx);writeu(out,c.size());writeu(out,rows.size());
    // Each row is two uint64_t words. Avoid relying on pair padding/layout.
    for(auto [h,code]:rows){writeu(out,h);writeu(out,code);}
    if(!out)throw runtime_error("write failed");
    cout<<"EMIT n="<<n<<" chunk="<<idx<<"/"<<c.size()<<" rows="<<rows.size()<<endl;
}
U find_start(ifstream& in,U len,U threshold){
    U a=0,b=len;
    while(a<b){
        U m=a+(b-a)/2;
        in.seekg(32+16*m,ios::beg);
        if(readu(in)<threshold)a=m+1;else b=m;
    }
    return a;
}
Stats scan_bucket(int n,const vector<Chunk>& c,const string& dir,int bits,U bucket){
    U nb=1ULL<<bits,lower=bucket<<(64-bits);
    vector<Row> rows;
    U declared=0;
    for(size_t i=0;i<c.size();++i){
        ifstream in(name(dir,n,i),ios::binary);
        if(!in)throw runtime_error("missing chunk");
        U nn=readu(in),idx=readu(in),cc=readu(in),len=readu(in);
        assert(nn==U(n)&&idx==i&&cc==c.size()&&len==c[i].count);
        declared+=len;
        in.seekg(0,ios::end);assert(U(in.tellg())==32+16*len);
        U a=find_start(in,len,lower);
        U b=bucket+1==nb?len:find_start(in,len,(bucket+1)<<(64-bits));
        in.seekg(32+16*a,ios::beg);
        for(U j=a;j<b;++j){
            U h=readu(in),code=readu(in);
            assert((h>>(64-bits))==bucket);
            rows.emplace_back(h,code);
        }
    }
    assert(declared==counts[n]);
    return analyze(rows,n);
}
int main(int argc,char** argv){
    string mode=argc>1?argv[1]:"all";
    if(mode=="plan"||mode=="emit"||mode=="scan"){
        if(argc<4)throw runtime_error("plan n target | emit n target idx dir | scan n target dir bits first last");
        int n=stoi(argv[2]);U target=stoull(argv[3]);
        if(n<4||n>28)throw runtime_error("4 <= n <= 28");
        init(n/2);auto v=tasks(n);auto c=chunks(v,target);
        if(mode=="plan"){
            for(size_t i=0;i<c.size();++i)cout<<i<<" "<<c[i].start<<" "<<c[i].end<<" "<<c[i].count<<"\n";
        }else if(mode=="emit"){
            if(argc!=6)throw runtime_error("emit n target idx dir");
            emit(n,v,c,stoull(argv[4]),argv[5]);
        }else{
            if(argc!=8)throw runtime_error("scan n target dir bits first last");
            int bits=stoi(argv[5]);U a=stoull(argv[6]),b=stoull(argv[7]);
            if(bits<1||bits>16||a>b||b>=(1ULL<<bits))throw runtime_error("bad bucket range");
            Stats S;
            for(U k=a;k<=b;++k){
                auto A=scan_bucket(n,c,argv[4],bits,k);
                A.print(n,"BUCKET "+to_string(k)+" ");S.add(A);
            }
            S.print(n,"TOTAL ");
            if(a==0&&b+1==(1ULL<<bits))assert(S.trees==counts[n]&&S.equal>0&&S.maximum>n/2-1);
        }
    }else{
        int a=argc>1?stoi(argv[1]):4,b=argc>2?stoi(argv[2]):20;
        if(a<4||b>24||a>b)throw runtime_error("4 <= first <= last <= 24");
        init(b/2);for(int n=a;n<=b;++n)census(n);
    }
}
