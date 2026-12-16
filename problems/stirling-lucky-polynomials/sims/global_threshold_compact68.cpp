// Exact threshold search for maximum Stirling displacement fibers.
// Agent68, 2026-12-07. g++ -O3 -std=c++17 global_threshold68.cpp -o global_threshold68
// Usage: ./global_threshold68 n. n<=20, conservative one-byte rounded caps, no heuristic pruning.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <unordered_map>
#include <vector>
using namespace std;
using U=uint32_t;using V=uint64_t;
struct Ent{U code;V count;bool operator==(const Ent&b)const{return code==b.code&&count==b.count;}};
using Profile=vector<Ent>;
struct Hash{size_t operator()(const Profile&p)const{V h=0x9e3779b97f4a7c15ULL;for(auto a:p){V x=V(a.code)*0xbf58476d1ce4e5b9ULL+a.count;x^=x>>30;x*=0xbf58476d1ce4e5b9ULL;x^=x>>27;x*=0x94d049bb133111ebULL;h^=x+(h<<6)+(h>>2);}return h;}};
struct Edge{U next;int d;};
int n;U N;V target;array<U,21> p{};array<V,21> fact{};vector<uint8_t> upper,enc;array<U,256> val{};
int decode(U x,array<int,20>&c,array<int,20>&q,int&top,int&height,int&twos,int&len){
    U y=x;int carry=0;top=-1;height=0;twos=0;
    len=0;for(int j=0;y;++j){++len;int a=y%3;y/=3;c[j]=a;if(a==1)top=j;if(a==2)++twos;
        carry=max(0,carry+a-1);q[j]=carry;height=max(height,carry);}
    return carry;
}
int edges(U x,const array<int,20>&c,const array<int,20>&q,int top,int carry,int len,array<Edge,20>&es){
    int end=len-1+carry,k=0;
    for(int j=len-1;j>=0;--j){if(q[j]==0)end=j;if((c[j]==1&&j==top)||(c[j]==2&&j>top)){int d=end-j;assert(d>=0&&d<2*n);es[k++]={x-p[j],d};}}
    return k;
}
uint8_t cap(V x){return enc[min(x,target+1)];}
U idx(U x){assert(x&&x%3);return x-x/3-1;}
U getupper(U x){if(!x)return 1;while(x%3==0)x/=3;return val[upper[idx(x)]];}
void make_encoding(){
    val[0]=0;int k=0;
    for(U x=1;x<=min<V>(64,target+1);++x)val[++k]=x;
    while(val[k]<target+1){assert(k<255);U z=val[k];val[++k]=min<V>(target+1,(1065ull*z+999)/1000);}
    enc.resize(target+2);int j=0;for(U x=0;x<=target+1;++x){while(val[j]<x)++j;enc[x]=j;assert(val[j]>=x);}
}
V bound(const Profile&v,V factor){
    V s=0;for(auto a:v){V u=getupper(a.code);assert(u);if(a.count>(target-s)/u)return target+1;s+=a.count*u;}
    if(factor>target/s)return target+1;return factor*s;
}
int main(int argc,char**argv){
    n=argc>1?atoi(argv[1]):15;assert(n>=1&&n<=20);
    p[0]=1;for(int j=1;j<=n;++j)p[j]=p[j-1]*3u;N=p[n];
    fact[0]=1;for(int i=1;i<=n;++i)fact[i]=fact[i-1]*i;
    target=fact[(n+1)/2];assert(target+1<=UINT32_MAX);
    make_encoding();upper.resize(2*(N/3));array<int,20>c{},q{};array<Edge,20>es{};array<V,40> sums{};
    auto t0=chrono::steady_clock::now();
    for(U base=1;base<N;base+=3)for(U x=base;x<=base+1;++x){int top,height,twos,len,carry=decode(x,c,q,top,height,twos,len);
        if(height<=1){
            // Exact previously proved binary suffix upper; all eligible d in {0,1}.
            int unmatched=0,s=0;for(int j=len-1;j>=0;--j)if(c[j]==1){if(q[j])++unmatched;else if(unmatched){--unmatched;++s;}}
            upper[idx(x)]=cap(fact[twos+s]/fact[s]);
        }else{
            int k=edges(x,c,q,top,carry,len,es);sums.fill(0);V mx=0;
            for(int i=0;i<k;++i){auto e=es[i];assert(e.next<x);sums[e.d]+=getupper(e.next);mx=max(mx,sums[e.d]);}
            assert(mx);upper[idx(x)]=cap(mx);
        }
        if((x&((1u<<24)-1))==0)cerr<<"precompute "<<x<<"/"<<N<<" elapsed "<<chrono::duration<double>(chrono::steady_clock::now()-t0).count()<<"\n";
    }
    cerr<<"n="<<n<<" states="<<N<<" capped root upper="<<getupper(N-1)<<" target="<<target<<" precompute seconds="<<chrono::duration<double>(chrono::steady_clock::now()-t0).count()<<"\n";
    unordered_map<Profile,V,Hash> cur,nxt;
    Profile initial{{N-1,1}};if(bound(initial,1)>target)cur.emplace(initial,1);
    array<Profile,40>by;size_t peak=cur.size();V tested=0,pruned=0;bool violation=false;
    for(int rank=1;rank<=2*n&&!cur.empty();++rank){
        nxt.clear();nxt.reserve(cur.size()*2);
        for(auto const&[v,factor]:cur){
            for(auto a:v){int top,height,twos,len,carry=decode(a.code,c,q,top,height,twos,len);int k=edges(a.code,c,q,top,carry,len,es);for(int i=0;i<k;++i)by[es[i].d].push_back({es[i].next,a.count});}
            for(int d=0;d<2*n;++d){auto&a=by[d];if(a.empty())continue;
                ++tested;sort(a.begin(),a.end(),[](Ent a,Ent b){return a.code<b.code;});size_t w=0;
                for(auto b:a){if(w&&a[w-1].code==b.code){assert(UINT64_MAX-a[w-1].count>=b.count);a[w-1].count+=b.count;}else a[w++]=b;}a.resize(w);
                if(bound(a,factor)<=target){++pruned;a.clear();continue;}
                if(rank==2*n){assert(a.size()==1&&a[0].code==0);cerr<<"VIOLATION count="<<a[0].count<<" factor="<<factor<<"\n";violation=true;}
                V g=0;for(auto b:a)g=std::gcd(g,b.count);assert(g);for(auto&b:a)b.count/=g;
                assert(UINT64_MAX/g>=factor);auto[it,fresh]=nxt.try_emplace(a,factor*g);if(!fresh)it->second=max(it->second,factor*g);a.clear();
            }
        }
        cur.swap(nxt);peak=max(peak,cur.size());cerr<<"rank "<<rank<<" surviving "<<cur.size()<<" tested "<<tested<<" pruned "<<pruned<<" elapsed "<<chrono::duration<double>(chrono::steady_clock::now()-t0).count()<<"\n";
    }
    assert(!violation&&cur.empty());
    cout<<"n="<<n<<" exact_max="<<target<<" states="<<N<<" peak_surviving="<<peak<<" tested="<<tested<<" pruned="<<pruned<<" PASS"<<endl;
}
