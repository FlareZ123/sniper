// Exact 27->26 deletion followed by at most three arbitrary edge toggles.
// C++17. Modular derivative expansion is a filter, integer recurrence decides.
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using U=uint32_t;using L=int64_t;using R=std::array<L,4>;
constexpr U p=1000000009,z=984460694,n=27,full=(1u<<n)-1, M=n*(n-1)/2;
const std::array<U,n> A={38322174,30441469,85131259,36683767,53264367,44941279,16809919,44351359,48840447,37584383,7126015,111917055,117878783,36478975,115573318,50166973,85117736,32856076,116045496,120893241,82543110,119467960,118932739,85379490,116068438,23919545,33380356};
U mul(U a,U b){return uint64_t(a)*b%p;} U add(U a,U b){U s=a+b;return s>=p?s-p:s;}
R exact(U s,const std::array<U,n>& a){if(!s)return {1,0,0,0};int v=__builtin_ctz(s);s&=s-1;auto b=exact(s,a),c=exact(s&a[v],a);return {b[0]-c[3],b[1]+c[0],b[2]+c[1]-3*c[3],b[3]+c[2]};}
struct Edge{U mask;int a,b;bool neg;};std::vector<Edge>E;int id[n][n];U zp[2][7];
// Packed descriptor: common-neighborhood mask, endpoint count and sign.
// 0 denotes an identically zero derivative (all actual endpoint counts >=2).
U desc(int i,int j=-1,int k=-1){
 U S=E[i].mask;bool neg=E[i].neg;if(j>=0){S|=E[j].mask;neg^=E[j].neg;}if(k>=0){S|=E[k].mask;neg^=E[k].neg;}
 U common=full;
 for(U T=S;T;T&=T-1){int v=__builtin_ctz(T);common&=A[v];U missing=(T&(T-1))&~A[v];while(missing){int w=__builtin_ctz(missing);missing&=missing-1;int e=id[v][w];if(e!=i&&e!=j&&e!=k)return 0;}}
 return common|(U(__builtin_popcount(S)+8*neg)<<27);
}
U eval(U d,U keep,const std::vector<U>& dp){if(!d)return 0;U q=d>>27;return mul(zp[q>>3][q&7],dp[(d&full)&keep]);}
int main(){for(U d=2;uint64_t(d)*d<=p;d++)assert(p%d);assert((1ull+3ull*mul(z,z)+mul(mul(z,z),mul(z,z)))%p==0);assert(exact(full,A)==R({0,0,0,0}));
 for(int i=0;i<27;i++)for(int j=i+1;j<27;j++){assert((A[i]>>j&1)==(A[j]>>i&1));id[i][j]=id[j][i]=E.size();E.push_back({(1u<<i)|(1u<<j),i,j,bool(A[i]>>j&1)});}assert(E.size()==M);
 zp[0][0]=1;for(int k=1;k<=6;k++)zp[0][k]=mul(zp[0][k-1],z);for(int k=0;k<=6;k++)zp[1][k]=p-zp[0][k];
 std::vector<U> dp(size_t(full)+1);dp[0]=1;for(U s=1;s<=full;s++){int v=__builtin_ctz(s);U t=s&(s-1);dp[s]=add(dp[t],mul(z,dp[t&A[v]]));}assert(dp[full]==0);
 std::vector<U> singles(M),pairs(M*M),triples;triples.reserve(M*(M-1)*(M-2)/6);uint64_t nz=0;
 for(int i=0;i<M;i++){singles[i]=desc(i);for(int j=i+1;j<M;j++){pairs[i*M+j]=desc(i,j);for(int k=j+1;k<M;k++){U d=desc(i,j,k);triples.push_back(d);nz+=bool(d);}}}
 std::cout<<"triple_descriptors="<<triples.size()<<" nonzero="<<nz<<std::endl;
 std::array<uint64_t,4> tested{},hits{},zeros{};
 for(int v=0;v<n;v++){
   U b=1u<<v,keep=full^b,base=dp[keep];std::vector<U> d(M),q(M*M);for(int i=0;i<M;i++){d[i]=eval(singles[i],keep,dp);for(int j=i+1;j<M;j++)q[i*M+j]=eval(pairs[i*M+j],keep,dp);}
   auto check=[&](U value,int i=-1,int j=-1,int k=-1){int t=(i>=0)+(j>=0)+(k>=0);tested[t]++;if(value)return;hits[t]++;auto a=A;for(int e:{i,j,k})if(e>=0){a[E[e].a]^=1u<<E[e].b;a[E[e].b]^=1u<<E[e].a;}if(exact(keep,a)==R({0,0,0,0})){zeros[t]++;std::cout<<"WITNESS removed="<<v<<" edges="<<i<<","<<j<<","<<k<<std::endl;}};
   check(base);size_t pos=0;
   for(int i=0;i<M;i++){
     bool vi=!(E[i].mask&b);U a=add(base,d[i]);if(vi)check(a,i);
     for(int j=i+1;j<M;j++){
       bool vij=vi&&!(E[j].mask&b);U c=add(add(a,d[j]),q[i*M+j]);if(vij)check(c,i,j);
       for(int k=j+1;k<M;k++,pos++)if(vij&&!(E[k].mask&b)){
         U r=add(add(add(c,d[k]),q[i*M+k]),q[j*M+k]);r=add(r,eval(triples[pos],keep,dp));check(r,i,j,k);
       }
     }
   }assert(pos==triples.size());
 }
 for(int t=0;t<=3;t++)std::cout<<"toggles="<<t<<" tested="<<tested[t]<<" modular_hits="<<hits[t]<<" exact_zeros="<<zeros[t]<<'\n';
}
