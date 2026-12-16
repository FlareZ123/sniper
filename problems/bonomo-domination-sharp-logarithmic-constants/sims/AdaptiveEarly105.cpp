// Exact lower kernels for law-dependent early thinning.
// Output: count,nk; descriptors n,s,r,cut; floor degree-N kernels at 1e-9.
// n actual marks, s auxiliary rate-correction marks, time polynomial power r.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <numeric>
#include <string>
#include <vector>
using namespace std;
using I=__int128_t;using U=uint64_t;
constexpr uint32_t D=1000000000U;constexpr I LIM=(I(1)<<126)-1;
int nb=16,N=9,bn=13,bd=20,emax=7,K=2,Q,B,q;
U C[64][32];vector<vector<I>>pw;vector<I>fac;
I mul(I a,I b){assert(a>=0&&b>=0&&(!b||a<=LIM/b));return a*b;}
uint32_t scale(I a,I b){assert(a>=0&&b>0&&b<=LIM/10);I whole=a/b;a%=b;U z=0;for(int k=0;k<9;k++){a*=10;z=z*10+U(a/b);a%=b;}z+=U(whole)*D;assert(z<=D);return z;}
vector<int> unrank(U r,int n){vector<int>x(n);int y=nb+n-2;for(int i=n;i>=1;--i){while(C[y][i]>r)y--;r-=C[y][i];x[i-1]=y-i+1;y--;}assert(!r);return x;}
// Base n actual marks: p^(n-1+s)(q-p)^r / (n! prod max(beta_i,cut)).
uint32_t early(const vector<int>&x,int s,int r,int cut){int n=x.size(),sum=0;I den=fac[n];for(int j:x){sum+=bn*j;den=mul(den,max(bn*(j+1),cut));}int l=max(0,Q-sum);if(l>=q)return 0;I m=1;for(int j=0;j<=r;j++)m=std::lcm((long long)m,(long long)(n+s+j));I num=0;for(int j=0;j<=r;j++){I z=mul(mul(m/(n+s+j),C[r][j]),mul(pw[r-j][q],pw[n+s+j][q]-pw[n+s+j][l]));num+=(j%2?-z:z);}assert(num>=0);return scale(num,mul(mul(den,m),pw[s+r][Q]));}
struct Spec{int n,s,r,cut;};
// Intermediate state (target n,s,r,cut; number of auxiliary marks already added).
struct Col{Spec p;int aux,prev;};
int main(int argc,char**argv){if(argc==7){nb=stoi(argv[1]);N=stoi(argv[2]);bn=stoi(argv[3]);bd=stoi(argv[4]);emax=stoi(argv[5]);K=stoi(argv[6]);}
 assert(nb>=2&&N>=3&&N<=11&&N%2&&2*bn>bd&&bn<bd&&K>=1&&K<=3&&emax<=N);Q=bd*nb;B=bn*nb;q=Q-B;
 vector<int>cuts={B,(2*B+q)/3,(B+2*q)/3,q,max(1,q*2/3)};sort(cuts.begin(),cuts.end());cuts.erase(unique(cuts.begin(),cuts.end()),cuts.end());
 for(int i=0;i<64;i++){C[i][0]=1;for(int j=1;j<=min(i,31);j++)C[i][j]=(i?C[i-1][j]+C[i-1][j-1]:0);}
 pw.assign(N+K+3,vector<I>(Q+1,1));fac.assign(N+K+3,1);for(int n=1;n<=N+K+2;n++){fac[n]=mul(fac[n-1],n);for(int j=0;j<=Q;j++)pw[n][j]=mul(pw[n-1][j],j);}
 vector<Spec>spec;vector<Col>cols;vector<int>finals;
 for(int cut:cuts)for(int n=2;n<=emax;n++)for(int s=0;s<=K&&n+s<=N;s++)for(int r=0;r<=K-s+1;r++){
  Spec z{n,s,r,cut};spec.push_back(z);int prev=-1;for(int a=0;a<=s;a++){cols.push_back({z,a,prev});prev=cols.size()-1;}finals.push_back(prev);
 }
 vector<vector<uint32_t>> old(cols.size());
 auto active=[](const Col&c,int d){return c.aux==c.p.s?d>=c.p.n+c.aux:d==c.p.n+c.aux;};
 for(int d=2;d<=N;d++){
  U count=C[nb+d-1][d];vector<vector<uint32_t>>nw(cols.size());vector<int>act;
  for(size_t j=0;j<cols.size();j++)if(active(cols[j],d)){nw[j].resize(count);act.push_back(j);}
  #pragma omp parallel for schedule(static)
  for(U rank=0;rank<count;rank++){
   auto x=unrank(rank,d);vector<U>pref(d+1),suf(d+1),sub(d);
   for(int i=0;i<d;i++)pref[i+1]=pref[i]+C[x[i]+i][i+1];assert(pref[d]==rank);for(int i=d-1;i>=1;i--)suf[i]=suf[i+1]+C[x[i]+i-1][i];for(int i=0;i<d;i++)sub[i]=pref[i]+suf[i+1];
   for(int j:act){auto c=cols[j];auto z=c.p;U val=0;
    if(d==z.n&&c.aux==0)val=early(x,z.s,z.r,z.cut);
    else if(d==z.n+c.aux&&c.aux>0){assert(c.prev>=0);for(int i=0;i<d;i++){int v=max(bn*x[i],z.cut);val+=U(old[c.prev][sub[i]])*(v-z.cut)/v;}val/=d;}
    else{for(U rr:sub)val+=old[j][rr];val/=d;}
    assert(val<=D);nw[j][rank]=val;
   }
  }
  old.swap(nw);cerr<<"degree "<<d<<" count "<<count<<" active "<<act.size()<<"\n";
 }
 string fname="adaptive-"+to_string(nb)+"-"+to_string(N)+"-"+to_string(bn)+"-"+to_string(bd)+"-"+to_string(emax)+"-"+to_string(K)+".bin";
 ofstream out(fname,ios::binary);U count=C[nb+N-1][N],nk=spec.size();out.write((char*)&count,8);out.write((char*)&nk,8);for(auto z:spec){int32_t a[4]={z.n,z.s,z.r,z.cut};out.write((char*)a,16);}for(int j:finals)out.write((char*)old[j].data(),count*4);assert(out);cerr<<"wrote "<<fname<<" columns "<<nk<<"\n";
}
