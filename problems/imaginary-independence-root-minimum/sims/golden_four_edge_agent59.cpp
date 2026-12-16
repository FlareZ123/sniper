// Exact deletion + four arbitrary surviving-edge toggles from the 27-vertex witness.
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <algorithm>
#include <cstdlib>
using U=uint32_t;using L=int64_t;using R=std::array<L,4>;
constexpr int N=27,M=N*(N-1)/2;
constexpr U full=(1u<<N)-1,p=67108729,z=29223695;
const std::array<U,N> A={38322174,30441469,85131259,36683767,53264367,44941279,16809919,44351359,48840447,37584383,7126015,111917055,117878783,36478975,115573318,50166973,85117736,32856076,116045496,120893241,82543110,119467960,118932739,85379490,116068438,23919545,33380356};
struct E{int a,b;U mask;bool neg;};std::array<E,M> es;int id[N][N];
U mul(U a,U b){return uint64_t(a)*b%p;} U add(U a,U b){U s=a+b;return s>=p?s-p:s;}
R exact(U s,const std::array<U,N>& a){if(!s)return {1,0,0,0};int v=__builtin_ctz(s);s&=s-1;auto b=exact(s,a),c=exact(s&a[v],a);return {b[0]-c[3],b[1]+c[0],b[2]+c[1]-3*c[3],b[3]+c[2]};}
U field(R r){L q=0;for(int k=3;k>=0;k--)q=(q*z+r[k])%p;return (q+p)%p;}
struct Desc {U mask;uint8_t power;bool neg;};
U zp[2][9];std::vector<U> dp;
Desc desc(int i,int j=-1,int k=-1,int l=-1){
 U S=0;bool neg=false;for(int e:{i,j,k,l})if(e>=0){S|=es[e].mask;neg^=es[e].neg;}
 U common=full;
 for(U T=S;T;T&=T-1){int v=__builtin_ctz(T);common&=A[v];U missing=(T&(T-1))&~A[v];while(missing){int w=__builtin_ctz(missing);missing&=missing-1;int e=id[v][w];if(e!=i&&e!=j&&e!=k&&e!=l)return {0,0,false};}}
 return {common,(uint8_t)__builtin_popcount(S),neg};
}
U eval(Desc d,U keep){return d.power?mul(zp[d.neg][d.power],dp[d.mask&keep]):0;}
struct Quad{std::array<uint16_t,4> e;Desc d;U endpoints;};
std::vector<Quad> quads;
// All absent pairs within W must be toggled. Choose remaining toggles from
// the present pairs; require their endpoints to cover W exactly.
void genW(U W){
 std::array<int,28> yes{},no{};int ny=0,nn=0;U common=full,covered=0;
 for(U T=W;T;T&=T-1){int v=__builtin_ctz(T);common&=A[v];for(U Q=T&(T-1);Q;Q&=Q-1){int w=__builtin_ctz(Q),e=id[v][w];if(es[e].neg)yes[ny++]=e;else {no[nn++]=e;covered|=es[e].mask;if(nn>4)return;}}}
 std::array<uint16_t,4> edges{};for(int k=0;k<nn;k++)edges[k]=no[k];const int need=4-nn;
 auto dfs=[&](auto&& self,int start,int d,U cover)->void{
  if(d==need){if(cover!=W)return;auto sorted=edges;std::sort(sorted.begin(),sorted.end());quads.push_back({sorted,{common,(uint8_t)__builtin_popcount(W),bool(need&1)},W});return;}
  if(__builtin_popcount(W&~cover)>2*(need-d))return;
  for(int j=start;j<=ny-(need-d);j++){edges[nn+d]=yes[j];self(self,j+1,d+1,cover|es[yes[j]].mask);}
 };dfs(dfs,0,0,covered);
}
void genSets(int start,int left,U W){if(!left){genW(W);return;}for(int v=start;v<=N-left;v++)genSets(v+1,left-1,W|(1u<<v));}
uint64_t choose4(uint64_t a){return a*(a-1)*(a-2)*(a-3)/24;}
struct Counts{uint64_t tested=0,baseHits=0,corrections=0,correctedHits=0,zeros=0;};
Counts run(int v){
 constexpr int m=325;U keep=full^(1u<<v),base=dp[keep];std::array<int,m> old{};std::array<int,M> idx{};idx.fill(-1);int cnt=0;for(int e=0;e<M;e++)if(!(es[e].mask&(1u<<v))){idx[e]=cnt;old[cnt++]=e;}assert(cnt==m);
 std::array<U,m> s{};std::vector<U> pairs(m*m);std::vector<U> triples(size_t(m)*(m-1)/2*m);std::array<int,m> row0{};for(int i=0;i<m;i++)row0[i]=i*(2*m-i-1)/2;
 auto row=[&](int i,int j){assert(i<j);return triples.data()+size_t(row0[i]+j-i-1)*m;};
 for(int i=0;i<m;i++){s[i]=eval(desc(old[i]),keep);for(int j=i+1;j<m;j++){pairs[i*m+j]=eval(desc(old[i],old[j]),keep);U* t=row(i,j);for(int k=j+1;k<m;k++)t[k]=eval(desc(old[i],old[j],old[k]),keep);}}
 Counts out;auto check=[&](const std::array<int,4>& e,bool corrected){auto a=A;for(int j:e){auto f=es[old[j]];a[f.a]^=1u<<f.b;a[f.b]^=1u<<f.a;}R r=exact(keep,a);if(corrected)assert(field(r)==0);if(r==R{0,0,0,0}){out.zeros++;
 #pragma omp critical
 {std::cout<<"WITNESS removed="<<v<<" edges=";for(int j:e)std::cout<<es[old[j]].a<<","<<es[old[j]].b<<" ";std::cout<<" masks=";for(int j=0;j<N;j++)if(j!=v)std::cout<<(a[j]&keep)<<",";std::cout<<std::endl;}
 }};
 // A root whose fourth derivative evaluates to zero is in the dense scan.
 // All terms are represented in [0,p), so the raw sum is < 16p < 2^31.
 std::array<U,m> sums{};for(int i=0;i<m;i++){const U*pi=&pairs[i*m];for(int j=i+1;j<m;j++){const U*pj=&pairs[j*m],*tij=row(i,j);U b=base+s[i]+s[j]+pi[j];for(int k=j+1;k<m;k++){const U*pk=&pairs[k*m],*tik=row(i,k),*tjk=row(j,k);U c=b+s[k]+pi[k]+pj[k]+tij[k];for(int l=k+1;l<m;l++)sums[l]=c+s[l]+pi[l]+pj[l]+pk[l]+tij[l]+tik[l]+tjk[l];for(int l=k+1;l<m;l++)if(sums[l]%p==0){out.baseHits++;check({i,j,k,l},false);}out.tested+=m-k-1;}}}
 assert(out.tested==choose4(m));
 // Check every nonzero symbolic fourth derivative, regardless of field value.
 for(const auto& q:quads){if(q.endpoints&(1u<<v))continue;int i=idx[q.e[0]],j=idx[q.e[1]],k=idx[q.e[2]],l=idx[q.e[3]];assert(0<=i&&i<j&&j<k&&k<l);U x=base+s[i]+s[j]+s[k]+s[l]+pairs[i*m+j]+pairs[i*m+k]+pairs[i*m+l]+pairs[j*m+k]+pairs[j*m+l]+pairs[k*m+l]+row(i,j)[k]+row(i,j)[l]+row(i,k)[l]+row(j,k)[l]+eval(q.d,keep);out.corrections++;if(x%p==0){out.correctedHits++;check({i,j,k,l},true);}}
 #pragma omp critical
 std::cout<<"d="<<v<<" tested="<<out.tested<<" trunc_hits="<<out.baseHits<<" corrections="<<out.corrections<<" corrected_hits="<<out.correctedHits<<" exact_zero_hits="<<out.zeros<<std::endl;
 return out;
}
int main(int argc,char**argv){int lo=argc>1?atoi(argv[1]):0,hi=argc>2?atoi(argv[2]):N;assert(0<=lo&&lo<hi&&hi<=N);
 for(U d=2;uint64_t(d)*d<=p;d++)assert(p%d);assert((1ull+3ull*mul(z,z)+mul(mul(z,z),mul(z,z)))%p==0);assert(exact(full,A)==R({0,0,0,0}));
 int e=0;for(int i=0;i<N;i++){assert(!(A[i]&(1u<<i)));for(int j=i+1;j<N;j++){assert((A[i]>>j&1)==(A[j]>>i&1));id[i][j]=id[j][i]=e;es[e++]={i,j,(1u<<i)|(1u<<j),bool(A[i]>>j&1)};}}assert(e==M);
 zp[0][0]=1;for(int k=1;k<=8;k++)zp[0][k]=mul(zp[0][k-1],z);for(int k=0;k<=8;k++)zp[1][k]=p-zp[0][k];
 dp.resize(size_t(full)+1);dp[0]=1;for(U S=1;S<=full;S++){int v=__builtin_ctz(S);U T=S&(S-1);dp[S]=add(dp[T],mul(z,dp[T&A[v]]));}assert(!dp[full]);
 for(int k=4;k<=8;k++)genSets(0,k,0);
 std::sort(quads.begin(),quads.end(),[](const Quad&a,const Quad&b){return a.e<b.e;});
 for(size_t j=0;j<quads.size();j++){auto q=quads[j];assert(!j||quads[j-1].e<q.e);auto d=desc(q.e[0],q.e[1],q.e[2],q.e[3]);assert(d.power==q.d.power&&d.mask==q.d.mask&&d.neg==q.d.neg);}
 std::cout<<"quad_descriptors="<<quads.size()<<std::endl;
 std::array<Counts,N> counts{};
 #pragma omp parallel for schedule(dynamic)
 for(int v=lo;v<hi;v++)counts[v]=run(v);
 Counts total;for(int v=lo;v<hi;v++){auto a=counts[v];total.tested+=a.tested;total.baseHits+=a.baseHits;total.corrections+=a.corrections;total.correctedHits+=a.correctedHits;total.zeros+=a.zeros;}
 std::cout<<"TOTAL tested="<<total.tested<<" trunc_hits="<<total.baseHits<<" corrections="<<total.corrections<<" corrected_hits="<<total.correctedHits<<" exact_zero_hits="<<total.zeros<<std::endl;
 return total.zeros?2:0;
}
