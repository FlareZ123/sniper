#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <numeric>
#include <vector>
#include <omp.h>
using namespace std;
constexpr int D=9, Q=8;
using Key=uint64_t;using Rows=array<uint16_t,D>;
uint64_t C[265][10];
string workdir(){const char* p=getenv("SNIPER_K9_DIR");return p?p:".";}
void init_choose(){for(int n=0;n<265;n++){C[n][0]=1;for(int k=1;k<=min(n,9);k++)C[n][k]=(n?C[n-1][k-1]+C[n-1][k]:0);}assert(C[264][9]<(1ULL<<63));}
Key pack_sorted(const Rows&a){Key k=0;for(int i=0;i<D;i++)k+=C[a[i]+i][i+1];return k;}
Rows unpack(Key k){Rows a{};int hi=263;for(int i=D-1;i>=0;i--){int l=i,r=hi;while(l<r){int m=(l+r+1)/2;if(C[m][i+1]<=k)l=m;else r=m-1;}a[i]=l-i;k-=C[l][i+1];hi=l-1;}assert(k==0);return a;}
// All ranking operations order invariant signatures; ties retain the same
// class number. Old rank is the most significant field, so refinement only
// splits and never reorders existing classes.
template<size_t N>int ranks(const array<uint64_t,N>&sig,array<int,N>&out,int n){array<int,N> idx{};iota(idx.begin(),idx.end(),0);sort(idx.begin(),idx.begin()+n,[&](int a,int b){return sig[a]<sig[b];});int r=0;for(int i=0;i<n;i++){if(i&&sig[idx[i]]!=sig[idx[i-1]])r++;out[idx[i]]=r;}return n?r+1:0;}
Key canon(Rows a,int q){
 array<uint16_t,Q> cols{};for(int i=0;i<D;i++)for(unsigned x=a[i];x;x&=x-1)cols[__builtin_ctz(x)]|=1u<<i;
 array<uint64_t,D> sr{};array<uint64_t,Q> sc{};array<int,D> rc{},rn{};array<int,Q> cc{},cn{};
 for(int i=0;i<D;i++)sr[i]=__builtin_popcount(a[i]);for(int j=0;j<q;j++)sc[j]=__builtin_popcount(cols[j]);
 int nr=ranks(sr,rc,D),nc=ranks(sc,cc,q);
 while(nr<D||nc<q){
   array<uint64_t,D> rr{};array<uint64_t,Q> cr{};
   for(int i=0;i<D;i++)rr[i]=uint64_t(rc[i])<<40;
   for(int j=0;j<q;j++)cr[j]=uint64_t(cc[j])<<40;
   for(int i=0;i<D;i++)for(unsigned x=a[i];x;x&=x-1){int j=__builtin_ctz(x);rr[i]+=1ULL<<(4*cc[j]);cr[j]+=1ULL<<(4*rc[i]);}
   int nr2=ranks(rr,rn,D),nc2=ranks(cr,cn,q);rc=rn;cc=cn;if(nr2==nr&&nc2==nc)break;nr=nr2;nc=nc2;
 }
 array<int,Q> p{};iota(p.begin(),p.end(),0);
 sort(p.begin(),p.begin()+q,[&](int i,int j){if(cc[i]!=cc[j])return cc[i]<cc[j];return cols[i]<cols[j];});
 Rows best;best.fill(65535);array<int,Q> inv{};
 auto eval=[&](){for(int j=0;j<q;j++)inv[p[j]]=j;Rows b{};for(int i=0;i<D;i++){unsigned y=0;for(unsigned x=a[i];x;x&=x-1)y|=1u<<inv[__builtin_ctz(x)];b[i]=y;}sort(b.begin(),b.end());if(b<best)best=b;};
 auto rec=[&](auto&&self,int s)->void{if(s==q){eval();return;}int e=s+1;while(e<q&&cc[p[e]]==cc[p[s]])e++;auto cmp=[&](int i,int j){return cols[i]<cols[j];};sort(p.begin()+s,p.begin()+e,cmp);do{self(self,e);}while(next_permutation(p.begin()+s,p.begin()+e,cmp));};
 if(nc==q)eval();else rec(rec,0);
 return pack_sorted(best);
}
void uniq(vector<Key>&x){sort(x.begin(),x.end());x.erase(unique(x.begin(),x.end()),x.end());}
void save(const vector<Key>&v,int q){string name=workdir()+"/profiles-q"+to_string(q)+".bin";ofstream f(name,ios::binary);uint64_t n=v.size();f.write((char*)&n,8);f.write((char*)v.data(),8*n);assert(f.good());}
vector<Key> load(int q){string name=workdir()+"/profiles-q"+to_string(q)+".bin";ifstream f(name,ios::binary);assert(f);uint64_t n;f.read((char*)&n,8);vector<Key>v(n);f.read((char*)v.data(),8*n);assert(f.good());return v;}
int main(int argc,char**argv){init_choose();int start=argc>1?atoi(argv[1]):0,end=argc>2?atoi(argv[2]):Q;vector<Key>prev;if(start==0){prev={0};save(prev,0);}else prev=load(start);
 vector<int> masks[10];for(int m=1;m<(1<<D);m++){int n=__builtin_popcount(m);if(n>=2)masks[n].push_back(m);}
 for(int q=start+1;q<=end;q++){
   auto begin=chrono::steady_clock::now();int threads=omp_get_max_threads();vector<vector<Key>> parts(threads);uint64_t cand=0;
#pragma omp parallel for schedule(dynamic,128) reduction(+:cand)
   for(size_t z=0;z<prev.size();z++){
     Rows a=unpack(prev[z]);int cost=0,mindeg=2;for(int j=0;j<q-1;j++){int r=0;for(int i=0;i<D;i++)r+=(a[i]>>j)&1;assert(r>=2);cost+=r/2;mindeg=max(mindeg,r);}int eq=0;for(int i=1;i<D;i++)if(a[i]==a[i-1])eq|=1<<i;
     auto& out=parts[omp_get_thread_num()];for(int r=mindeg;r<=D&&cost+r/2<D;r++)for(int m:masks[r]){if((m&~(m<<1)&eq)!=0)continue;Rows b=a;for(int i=0;i<D;i++)if(m>>i&1)b[i]|=1u<<(q-1);out.push_back(canon(b,q));cand++;}
     if(out.size()>8000000 && (z%1024==0))uniq(out);
   }
#pragma omp parallel for schedule(static)
   for(int i=0;i<threads;i++)uniq(parts[i]);
   vector<Key> next;size_t sum=0;for(auto&v:parts)sum+=v.size();next.reserve(sum);for(auto&v:parts){next.insert(next.end(),v.begin(),v.end());vector<Key>().swap(v);}uniq(next);prev.swap(next);save(prev,q);cerr<<"q="<<q<<" candidates="<<cand<<" canonical="<<prev.size()<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-begin).count()<<"\n";
 }
 return 0;
}
