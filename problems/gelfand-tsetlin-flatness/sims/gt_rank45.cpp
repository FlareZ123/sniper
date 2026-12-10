// Exact projected Jucys--Murphy rank over F_2, packed in 64 lanes.
// g++ -O3 -march=native -fopenmp -std=c++20 gt_rank45.cpp -o gt_rank45
// ./gt_rank45 10; ./gt_rank45 11 10 [extra coordinates]
#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <fstream>
#include <iostream>
#include <numeric>
#include <random>
#include <string>
#include <vector>
#include <immintrin.h>
#include <omp.h>
using namespace std;
using W=uint64_t;
constexpr int B=7;
int fact[12], invcount[12];
// Index w=h(i,n-1), with h fixing n-1 and i=n-1 denoting identity.
// The digit i (position of the largest value) is the high digit.
vector<int> maps[B+1][B][B], adj[B+1][B];
struct Tr {int k,i,j;};
// If output permutation is h t_k, its right translate by (i,j)
// is h (i',j') t_{k'}, with i'=j' encoding identity.
Tr splitT(int n,int i,int j,int k){
    const int z=n-1;
    if(i==j) return {k,0,0};
    if(k==i||k==j){
        int kp=k==i?j:i;
        if(i==z||j==z) return {kp,0,0};
        return {kp,i,j};
    }
    return {k,i==z?k:i,j==z?k:j};
}
void prepare(){
    fact[0]=1; invcount[0]=invcount[1]=1;
    for(int n=1;n<=11;n++){fact[n]=fact[n-1]*n;if(n>=2)invcount[n]=invcount[n-1]+(n-1)*invcount[n-2];}
    maps[1][0][0]={0};
    for(int n=2;n<=B;n++){
        int m=fact[n-1];
        for(int i=0;i<n;i++)for(int j=0;j<n;j++){
            auto &a=maps[n][i][j];a.resize(fact[n]);
            for(int k=0;k<n;k++){
                auto [kp,u,v]=splitT(n,i,j,k);
                auto &b=maps[n-1][u][v];
                for(int r=0;r<m;r++)a[k*m+r]=kp*m+b[r];
            }
        }
        for(int i=0;i<n;i++){
            auto &a=adj[n][i];a.resize((n-1)*fact[n]);
            for(int r=0;r<fact[n];r++)for(int j=0,s=0;j<n;j++)if(i!=j)a[r*(n-1)+s++]=maps[n][i][j][r];
        }
    }
}
inline void xorcopy(const W* __restrict a,W* __restrict b,int n){for(int r=0;r<n;r++)b[r]^=a[r];}
void addT(int n,int i,int j,const W* __restrict a,W* __restrict b){
    if(i==j){xorcopy(a,b,fact[n]);return;}
    if(n<=B){auto *p=maps[n][i][j].data();for(int r=0;r<fact[n];r++)b[r]^=a[p[r]];return;}
    const int m=fact[n-1];
    for(int k=0;k<n;k++){
        auto [kp,u,v]=splitT(n,i,j,k);
        addT(n-1,u,v,a+size_t(kp)*m,b+size_t(k)*m);
    }
}
void K(int n,int i,const W* __restrict a,W* __restrict b);
void Kblock(int n,int i,int k,const W* __restrict a,W* __restrict b){
    int m=fact[n-1],z=n-1; b+=size_t(k)*m;
    if(k==i){
        // k=i: every generator moves the maximal value to j.
        fill(b,b+m,0);
        for(int j=0;j<n;j++)if(j!=i){
            if(i==z||j==z)xorcopy(a+size_t(j)*m,b,m);
            else addT(n-1,i,j,a+size_t(j)*m,b);
        }
    }else{
        K(n-1,i==z?k:i,a+size_t(k)*m,b);
        if(i==z||k==z)xorcopy(a+size_t(i)*m,b,m);
        else addT(n-1,i,k,a+size_t(i)*m,b);
    }
}
void K(int n,int i,const W* __restrict a,W* __restrict b){
    if(n==1){b[0]=0;return;}
    if(n<=B){
        const int* p=adj[n][i].data();
        if(n==7){for(int r=0;r<fact[n];r++,p+=6)b[r]=a[p[0]]^a[p[1]]^a[p[2]]^a[p[3]]^a[p[4]]^a[p[5]];}
        else{for(int r=0;r<fact[n];r++){W s=0;for(int j=0;j<n-1;j++)s^=a[*p++];b[r]=s;}}
        return;
    }
    for(int k=0;k<n;k++)Kblock(n,i,k,a,b);
}
void mult(int n,const W* a,W* b){
    if(n<=B){K(n,n-1,a,b);return;}
    #pragma omp parallel for schedule(static)
    for(int k=0;k<n;k++)Kblock(n,n-1,k,a,b);
}
vector<int> decode(int n,int p){
    if(n==1)return {0};
    int k=p/fact[n-1];auto h=decode(n-1,p%fact[n-1]);h.push_back(n-1);swap(h[k],h[n-1]);return h;
}
int encode(vector<int> w){
    int r=0;
    for(int n=w.size();n>1;n--){int k=find(w.begin(),w.begin()+n,n-1)-w.begin();assert(k<n);r+=k*fact[n-1];swap(w[k],w[n-1]);}
    return r;
}
int signbit(int n,int p){int s=0;for(;n>1;n--){s^=p/fact[n-1] != n-1;p%=fact[n-1];}return s;}
void selftest(){
    mt19937_64 g(0x69746c6c);
    for(int n=2;n<=8;n++){
        vector<W>a(fact[n]),b(fact[n]);for(W& x:a)x=g();
        for(int i=0;i<n;i++){
            K(n,i,a.data(),b.data());
            for(int r=0;r<fact[n];r++){
                auto w=decode(n,r);assert(encode(w)==r);W e=0;
                for(int j=0;j<n;j++)if(j!=i){swap(w[i],w[j]);e^=a[encode(w)];swap(w[i],w[j]);}
                assert(b[r]==e);
            }
        }
    }
    cout<<"literal permutation multiplication PASS through n=8"<<endl;
}
// Transpose 64x64 bit matrix with bit 0 convention: output[j] bit i = input[i] bit j.
void transpose(W a[64]){
    W m=0x00000000FFFFFFFFULL;
    for(int j=32;j;j>>=1,m^=m<<j)for(int k=0;k<64;k=(k+j+1)&~j){
        W t=(a[k]^(a[k+j]>>j))&m;a[k]^=t;a[k+j]^=t<<j;
    }
    // The standard butterfly above reflects both axes; undo the reflection.
    for(int i=0;i<32;i++)swap(a[i],a[63-i]);
    for(int i=0;i<64;i++){
        W x=a[i];x=((x&0x5555555555555555ULL)<<1)|((x>>1)&0x5555555555555555ULL);
        x=((x&0x3333333333333333ULL)<<2)|((x>>2)&0x3333333333333333ULL);
        x=((x&0x0F0F0F0F0F0F0F0FULL)<<4)|((x>>4)&0x0F0F0F0F0F0F0F0FULL);
        a[i]=__builtin_bswap64(x);
    }
}
void testtranspose(){
    for(int i=0;i<64;i++)for(int j=0;j<64;j++){W a[64]{};a[i]=W(1)<<j;transpose(a);for(int k=0;k<64;k++)assert(a[k]==(k==j?W(1)<<i:0));}
}
struct Rank{
    vector<vector<W>> rows; int m,cnt=0;
    Rank(int m):rows(m),m(m){}
    bool insert(W* v){
        int h=(m+63)/64-1;
        while(h>=0){
            W x=v[h];if(!x){h--;continue;}
            int k=63-__builtin_clzll(x),p=64*h+k;assert(p<m);
            auto& u=rows[p];
            if(u.empty()) {u.assign(v,v+h+1);cnt++;return true;}
            xorcopy(u.data(),v,h+1);
        }
        return false;
    }
};
using Exp=array<uint8_t,10>;
struct Basis{vector<Exp> exp;vector<int> piv;};
string path(int n,const string& ext){return "basis"+to_string(n)+ext;}
void write_meta(int n,const Basis& b){
    ofstream f(path(n,".meta"));assert(f);f<<b.exp.size()<<" "<<b.piv.size()<<"\n";
    for(auto e:b.exp){for(int j=0;j<n-1;j++)f<<int(e[j])<<" ";f<<"\n";}
    for(int p:b.piv)f<<p<<"\n";assert(f);
}
Basis read_meta(int n){
    ifstream f(path(n,".meta"));assert(f);int k,l;f>>k>>l;Basis b;b.exp.resize(k);b.piv.resize(l);
    for(auto& e:b.exp)for(int j=0;j<n-1;j++){int x;f>>x;e[j]=x;}
    for(int& p:b.piv)f>>p;assert(f);return b;
}
struct Writer{
    int N,used=0; vector<W> buf;ofstream f;int groups=0;
    Writer(int n,bool save):N(fact[n]),buf(save?N:0){if(save){f.open(path(n,".bin"),ios::binary|ios::trunc);assert(f);}}
    void flush(){assert(f);f.write((char*)buf.data(),size_t(N)*8);assert(f);groups++;used=0;fill(buf.begin(),buf.end(),0);}
    void put(const W* a,W mask){
        if(buf.empty()||!mask)return;int n=__builtin_popcountll(mask),first=min(n,64-used);
        W lowmask=first==64?~W(0):(W(1)<<first)-1;
        #pragma omp parallel for if(N>=100000) schedule(static)
        for(int i=0;i<N;i++)buf[i]|=(_pext_u64(a[i],mask)&lowmask)<<used;
        used+=first;if(used==64)flush();
        if(first<n){
            assert(used==0&&first<64);
            #pragma omp parallel for if(N>=100000) schedule(static)
            for(int i=0;i<N;i++)buf[i]=_pext_u64(a[i],mask)>>first;
            used=n-first;
        }
    }
    void finish(){if(!buf.empty()&&used)flush();if(f.is_open()){f.close();assert(f);}}
};
// Exact F2 annihilating degrees, verified independently by the marked-cycle
// recurrence script. Each degree also follows by literal power evaluation.
const int bound[12]={0,1,2,3,5,5,7,7,9,9,11,11};
// Project a packed array onto parity-specific coordinates, transpose into lane rows.
void project(const vector<int>& coords,const W* a,vector<W>& proj){
    int L=(coords.size()+63)/64;proj.resize(size_t(64)*L);
    for(int i=0;i<L;i++){
        W t[64]{};int h=min(64,int(coords.size())-64*i);
        for(int j=0;j<h;j++)t[j]=a[coords[64*i+j]];
        transpose(t);for(int j=0;j<64;j++)proj[size_t(j)*L+i]=t[j];
    }
}
Basis step(int n,const Basis& prev,int target,bool save,int extra){
    const int m=fact[n-1],N=fact[n];
    vector<int> all;all.reserve(size_t(n)*prev.piv.size()+extra);
    for(int k=0;k<n;k++)for(int p:prev.piv)all.push_back(k*m+p);
    // Optional additional deterministic coordinate sampling, only to strengthen a lower bound.
    if(extra){mt19937 g(0x45+n);for(int j=0;j<extra;j++)all.push_back(g()%N);}
    sort(all.begin(),all.end());all.erase(unique(all.begin(),all.end()),all.end());
    vector<int> coords[2];for(int p:all)coords[signbit(n,p)].push_back(p);
    Rank ranks[2]={Rank(coords[0].size()),Rank(coords[1].size())};
    vector<W> proj[2],a(N),b(N),parent(m);Writer writer(n,save);
    Basis out;out.exp.reserve(target);ifstream f(path(n-1,".bin"),ios::binary);assert(f);
    const int groups=(prev.exp.size()+63)/64;int tried=0,powers=0;
    double tm=0,tr=0,tw=0;auto begin=chrono::steady_clock::now();
    auto tnow=[](){return chrono::steady_clock::now();};
    auto sec=[](auto a,auto b){return chrono::duration<double>(b-a).count();};
    for(int g=0;g<groups;g++){
        f.read((char*)parent.data(),size_t(m)*8);assert(f);
        fill(a.begin(),a.end(),0);copy(parent.begin(),parent.end(),a.begin()+size_t(n-1)*m);
        int lanes=min(64,int(prev.exp.size())-64*g);int par[64]{};
        for(int i=0;i<lanes;i++)for(int j=0;j<n-2;j++)par[i]^=prev.exp[64*g+i][j]&1;
        for(int j=0;j<bound[n]&&int(out.exp.size())<target;j++){
            auto t=tnow();
            for(int p=0;p<2;p++)if(ranks[p].cnt<invcount[n]/2)project(coords[p],a.data(),proj[p]);
            W selected=0;
            for(int i=0;i<lanes&&int(out.exp.size())<target;i++){
                int p=par[i]^(j&1);if(ranks[p].cnt==invcount[n]/2)continue;
                tried++;int L=(coords[p].size()+63)/64;
                if(ranks[p].insert(proj[p].data()+size_t(i)*L)){
                    selected|=W(1)<<i;Exp e=prev.exp[64*g+i];e[n-2]=j;out.exp.push_back(e);
                }
            }
            tr+=sec(t,tnow());t=tnow();writer.put(a.data(),selected);tw+=sec(t,tnow());
            if(int(out.exp.size())>=target)break;
            if(j+1<bound[n]){t=tnow();mult(n,a.data(),b.data());a.swap(b);tm+=sec(t,tnow());powers++;}
        }
        if(n>=9&&(g%5==4||g+1==groups||int(out.exp.size())>=target))cout<<"n="<<n<<" batch "<<g+1<<"/"<<groups<<" rank="<<out.exp.size()<<" ("<<ranks[0].cnt<<","<<ranks[1].cnt<<") power="<<powers<<" time mult/rank/write="<<tm<<"/"<<tr<<"/"<<tw<<endl;
        if(int(out.exp.size())>=target)break;
    }
    for(int p=0;p<2;p++)for(int i=0;i<int(coords[p].size());i++)if(!ranks[p].rows[i].empty())out.piv.push_back(coords[p][i]);
    sort(out.piv.begin(),out.piv.end());assert(out.piv.size()==out.exp.size());writer.finish();write_meta(n,out);
    cout<<"n="<<n<<" F2 rank_lower="<<out.exp.size()<<" target="<<target<<" even="<<ranks[0].cnt<<" odd="<<ranks[1].cnt<<" coords="<<all.size()<<" tries="<<tried<<" powers="<<powers<<" sec="<<sec(begin,tnow())<<(int(out.exp.size())==target?" TARGET":" INCOMPLETE")<<endl;
    return out;
}
int main(int argc,char**argv){
    int maxn=argc>1?atoi(argv[1]):10,start=argc>2?atoi(argv[2]):1,extra=argc>3?atoi(argv[3]):0;
    assert(maxn>=2&&maxn<=11&&start>=1&&start<maxn&&extra>=0);
    prepare();testtranspose();selftest();
    Basis b;if(start==1){b.exp.push_back({});b.piv.push_back(0);ofstream f(path(1,".bin"),ios::binary|ios::trunc);W x=1;f.write((char*)&x,8);assert(f);write_meta(1,b);}else b=read_meta(start);
    assert(int(b.exp.size())==invcount[start]);
    for(int n=start+1;n<=maxn;n++){
        int target=n==11?35694:invcount[n];b=step(n,b,target,n<11,n==maxn?extra:0);
        if(int(b.exp.size())!=target)return 2;
    }
}
