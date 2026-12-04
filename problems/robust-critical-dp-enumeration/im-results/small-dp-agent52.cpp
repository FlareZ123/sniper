// Exact full-cover counts and robustness for the six indecomposable 4-critical
// graphs on 7 or 8 vertices. g++ -O3 -std=c++17 -mavx2 small_dp.cpp -o small_dp
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <string>
#include <vector>
#include <immintrin.h>
using namespace std;
using Vec=array<uint8_t,128>;using Perm=array<int,4>;using Edge=pair<int,int>;
struct Rec{Vec v;uint32_t t;};
int dot(const Vec&a,const Vec&b){
 auto acc=_mm256_setzero_si256(),one=_mm256_set1_epi16(1);
 for(int i=0;i<128;i+=32)acc=_mm256_add_epi32(acc,_mm256_madd_epi16(_mm256_maddubs_epi16(_mm256_loadu_si256((const __m256i*)(a.data()+i)),_mm256_loadu_si256((const __m256i*)(b.data()+i))),one));
 auto s=_mm_add_epi32(_mm256_castsi256_si128(acc),_mm256_extracti128_si256(acc,1));s=_mm_add_epi32(s,_mm_shuffle_epi32(s,0x4e));s=_mm_add_epi32(s,_mm_shuffle_epi32(s,0xb1));return _mm_cvtsi128_si32(s);
}
bool le(const Vec&a,const Vec&b){auto z=_mm256_setzero_si256();for(int i=0;i<128;i+=32)z=_mm256_or_si256(z,_mm256_subs_epu8(_mm256_loadu_si256((const __m256i*)(a.data()+i)),_mm256_loadu_si256((const __m256i*)(b.data()+i))));return _mm256_testz_si256(z,z);}
int sum(const Vec&a){return accumulate(a.begin(),a.end(),0);}
struct DSU{int p[8];DSU(){iota(p,p+8,0);}int f(int x){return p[x]==x?x:p[x]=f(p[x]);}bool add(Edge e){int i=f(e.first),j=f(e.second);if(i==j)return false;p[i]=j;return true;}};
struct Config{int n;string E,S,A;};
struct Piece{vector<int>out;vector<Edge>tree,chords;vector<uint64_t> masks;int K,N,r;};
struct Search{
 Config g;int q,K,N;vector<Perm>P;vector<vector<int>> conj;vector<Edge>E,T;vector<int>S;Piece A,B;vector<array<int,8>>boundary;
 Search(Config c,int q0):g(c),q(q0){
  Perm p={0,1,2,3};do{P.push_back(p);}while(next_permutation(p.begin(),p.begin()+q));K=P.size();
  conj.assign(K,vector<int>(K));for(int s=0;s<K;s++)for(int t=0;t<K;t++){Perm u={0,1,2,3};for(int i=0;i<q;i++)u[P[s][i]]=P[s][P[t][i]];conj[s][t]=find(P.begin(),P.end(),u)-P.begin();assert(conj[s][t]<K);}
  for(int i=0;i<(int)c.E.size();i+=2)E.push_back({c.E[i]-'0',c.E[i+1]-'0'});sort(E.begin(),E.end());
  int sm=0,am=0;for(char x:c.S){S.push_back(x-'0');sm|=1<<(x-'0');}for(char x:c.A){A.out.push_back(x-'0');am|=1<<(x-'0');}for(int i=0;i<c.n;i++)if(!((sm|am)>>i&1))B.out.push_back(i);
  DSU d;for(auto e:E)if((sm>>e.first&1)&&(sm>>e.second&1))if(d.add(e))T.push_back(e);assert(T.size()+1==S.size());
  A.tree=B.tree=T;
  for(auto e:E){if(find(T.begin(),T.end(),e)!=T.end())continue;int i=e.first,j=e.second;if((sm>>i&1)&&(sm>>j&1)){A.chords.push_back(e);continue;}
   bool inA=((am>>i&1)||(am>>j&1));if(inA)assert(((sm|am)>>i&1)&&((sm|am)>>j&1));
   Piece &b=inA?A:B;if(d.add(e))b.tree.push_back(e);else b.chords.push_back(e);
  }
  assert(A.tree.size()+1==S.size()+A.out.size());assert(B.tree.size()+1==S.size()+B.out.size());assert(A.chords.size()+B.chords.size()==E.size()-g.n+1);assert(A.chords.size()<=3&&B.chords.size()<=4);
  array<int,8>x{};int power=1;for(int v:S)power*=q;for(int a=0;a<power;a++){int h=a;for(int v:S){x[v]=h%q;h/=q;}bool ok=true;for(auto [i,j]:T)if(x[i]==x[j])ok=false;if(ok)boundary.push_back(x);}N=boundary.size();assert(N<=128);
  init(A);init(B);
 }
 void init(Piece&b){b.K=K;b.N=N;b.r=b.chords.size();b.masks.assign((b.r*K+1)*N,0);for(int u=0;u<N;u++){
   int power=1;for(int v:b.out)power*=q;assert(power<=64);int z=0;for(int a=0;a<power;a++){auto x=boundary[u];int h=a;for(int v:b.out){x[v]=h%q;h/=q;}bool ok=true;for(auto[i,j]:b.tree)if(x[i]==x[j])ok=false;if(!ok)continue;assert(z<64);uint64_t bit=1ull<<z++;b.masks[b.r*K*N+u]|=bit;
    for(int e=0;e<b.r;e++){auto [i,j]=b.chords[e];for(int t=0;t<K;t++)if(P[t][x[i]]!=x[j])b.masks[(e*K+t)*N+u]|=bit;}
   }
  }}
 uint32_t powk(int r){uint32_t a=1;while(r--)a*=K;return a;}
 vector<int> decode(uint32_t t,int r){vector<int>v(r);for(int i=r-1;i>=0;i--){v[i]=t%K;t/=K;}return v;}
 uint32_t encode(const vector<int>&t){uint32_t a=0;for(int j:t)a=a*K+j;return a;}
 Vec value(const Piece&b,uint32_t t){Vec v{};auto a=decode(t,b.r);for(int u=0;u<N;u++){uint64_t m=b.masks[b.r*K*N+u];for(int e=0;e<b.r;e++)m&=b.masks[(e*K+a[e])*N+u];v[u]=__builtin_popcountll(m);}return v;}
 int orbit_size(uint32_t t,int r){auto a=decode(t,r);int stab=0;for(int s=0;s<K;s++){uint32_t b=0;for(int i:a)b=b*K+conj[s][i];if(b<t)return 0;stab+=b==t;}assert(stab&&K%stab==0);return K/stab;}
 void printpiece(const Piece&b,uint32_t t){auto a=decode(t,b.r);for(int i=0;i<b.r;i++){cout<<b.chords[i].first<<b.chords[i].second<<":";for(int j=0;j<q;j++)cout<<P[a[i]][j];cout<<" ";}}
 void run(){
  vector<Rec> all;for(uint32_t a=0;a<powk(A.r);a++)all.push_back({value(A,a),a});
  vector<Rec> keep;if(q==3)keep=all;else{sort(all.begin(),all.end(),[](auto&a,auto&b){int s=sum(a.v),t=sum(b.v);return s!=t?s<t:a.v<b.v;});for(auto&a:all){bool dom=false;for(auto&b:keep)if(le(b.v,a.v)){dom=true;break;}if(!dom)keep.push_back(a);}}
  int ordinary=dot(value(A,0),value(B,0));uint64_t bad=0,reps=0,total=0,checks=0;int best=1000000000;uint32_t wa=0,wb=0;
  for(uint32_t b=0;b<powk(B.r);b++){int orb=q==3?1:orbit_size(b,B.r);if(!orb)continue;reps++;total+=orb;auto v=value(B,b);for(auto&a:keep){int n=dot(a.v,v);checks++;if(!n)bad++;if(n<best){best=n;wa=a.t;wb=b;}}}
  assert(total==powk(B.r));cout<<"n="<<g.n<<" m="<<E.size()<<" E="<<g.E<<" S="<<g.S<<" A="<<g.A<<" q="<<q<<" N="<<N<<" r="<<A.r<<","<<B.r<<" Pareto="<<keep.size()<<" B-reps="<<reps<<" B-total="<<total<<" checks="<<checks<<" ordinary="<<ordinary<<" minimum="<<best<<" bad="<<bad<<"\n";
  if(q==3){assert(ordinary==0);if(bad==1)assert(wa==0&&wb==0);}cout<<" witness ";printpiece(A,wa);printpiece(B,wb);cout<<endl;
 }
};
int main(){
 vector<Config> c={
 // The selected connected separator and one side; omitted vertices form other side.
 {7,"0102030412162634354556","016","2"},
 {7,"030406131516242526343545","0145","26"},
 {8,"0106071213141723273445565767","157","06"},
 {8,"0104061215161723273437455767","0137","45"},
 {8,"0103061214232735374546475767","0347","12"},
 {8,"01040712161723273435455667","0126","345"}
 };
 for(auto g:c){Search(g,3).run();Search(g,4).run();}cout<<"PASS\n";
}
