// Exhaustive certificate for n16-residual-104-agent26.md.
// g++ -O3 -march=native -std=c++17 check-n16-residual-104.cpp -o check104
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
int pc(unsigned x){return __builtin_popcount(x);}
int fold(int x){return (x&32768)?(x^65535):x;}
int rank2(const vector<int>& a){
 int basis[16]={},r=0;
 for(int z:a)while(z){int j=31-__builtin_clz((unsigned)z);if(basis[j])z^=basis[j];else{basis[j]=z;++r;break;}}
 return r;
}
const int K4[9]={1820,364,-36,-20,28,-20,-36,364,1820};

// Exact small arithmetic bounds in the analytic cases.
void small_bounds(){
 int mn[3]={10000,10000,10000};
 for(int cross=0;cross<16;++cross){
  vector<int> G={2,1,8,4};
  for(int i=0;i<2;++i)for(int j=0;j<2;++j)if((cross>>(2*i+j))&1){G[i]|=1<<(2+j);G[2+j]|=1<<i;}
  int a=rank2(G)/2;assert(a==1||a==2);
  for(int lam=0;lam<16;++lam){
   int sum=1820;
   for(int w=1;w<16;++w){
    int x[4];for(int i=0;i<4;++i)x[i]=(w>>i)&1;
    int q=x[0]+x[1]+x[0]*x[1]+x[2]+x[3]+x[2]*x[3];
    for(int i=0;i<2;++i)for(int j=0;j<2;++j)q+=((cross>>(2*i+j))&1)*x[i]*x[2+j];
    int ell=pc(w&lam)&1;q=(q+ell)&1;
    sum+=q?(ell?20:-20):(ell?-28:-36);
   }
   mn[a]=min(mn[a],(sum+15)/16);
  }
 }
 assert(mn[1]==88&&mn[2]==86);
 cout<<"rank-four rare-syndrome lower bounds: "<<mn[1]<<" "<<mn[2]<<'\n';
 int minsum=100000;
 for(int g0=1;g0<=5;++g0)for(int gp=1;gp<=6-g0;++gp){
  int gq=7-g0-gp,G[7];(void)gq;
  for(int j=0;j<7;++j)G[j]=j<g0?0:(j<g0+gp?1:2);
  int base=7*1820,mx[4]={0,0,0,0};
  for(int c=1;c<128;++c)if(!(pc(c)&1)){
   int v=0;for(int j=0;j<7;++j)if(c>>j&1)v^=G[j];
   int A=0;for(int j=0;j<7;++j){
    int polar=(((G[j]&1)&&(v&2))^((G[j]&2)&&(v&1)));
    A+=((polar^((c>>j)&1))?-1:1);
   }
   if(v==3)A=-A;mx[v]=max(mx[v],A);base+=A>=0?-36*A:28*A;
  }
  int M=*max_element(mx,mx+4),M3=mx[1]+mx[2]+mx[3];
  int penalty=max({6*M,M3+4*mx[0],2*M3+3*mx[0]});
  assert(mx[0]==3&&M<=3);
  minsum=min(minsum,(base-328*penalty+63)/64);
 }
 assert(minsum==16);
 cout<<"rank-six polar-rank-two extra single-bad lower bound: "<<minsum<<'\n';
}

// Even folded representatives have high bit zero; deleting their lowest
// bit identifies the classes with 0,...,16383, respecting XOR.
uint64_t closed[16384][256];
void prep_closed(){
 vector<int> offs={0};
 for(int u=0;u<32768;++u)if(pc(u)==8)offs.push_back(u>>1);
 assert(offs.size()==6436);
 for(int b=0;b<16384;++b)for(int x:offs){int z=b^x;closed[b][z>>6]|=1ull<<(z&63);}
}
int actual_residual(const vector<int>& W,const vector<int>& B){
 const uint64_t *a[7];for(int i=0;i<7;++i)a[i]=closed[W[B[i]]>>1];
 int c=0;
 for(int j=0;j<256;++j)c+=__builtin_popcountll(~(a[0][j]|a[1][j]|a[2][j]|a[3][j]|a[4][j]|a[5][j]|a[6][j]));
 return c;
}

int r,l,k,threshold,blockpar[6],mult[8],outside,rootcount;
vector<int> part,rootbasis;
long long tested,spaces,lows,feasible,subsets,smallsum;
int minactual=100000,minsum=100000;
uint64_t agree[64],allow[64][64];
void prep_allow(const vector<int>& Q){
 int n=1<<r;uint64_t full=(1ull<<n)-1;
 for(int j=0;j<n;++j){agree[j]=0;for(int lam=0;lam<n;++lam)if((pc(j&lam)&1)==Q[j])agree[j]|=1ull<<lam;}
 for(int j=0;j<n;++j)for(int i=0;i<n;++i)allow[j][i]=(i==j)?full:(full^agree[i^j]);
}
void check_B(const vector<int>& W,const vector<int>& vals,const vector<int>& B){
 vector<int> chosen(B.begin()+1,B.end());if(rank2(chosen)<r)return;
 ++subsets;
 uint64_t full=(1ull<<(1<<r))-1,possible=full;
 for(int i:B)possible&=agree[i];
 if(possible)return; // consistent all-good: analytic bound suffices
 int total=0,one=0;
 for(int j:B){
  possible=full;for(int i:B)possible&=allow[j][i];
  if(possible){assert((possible&(possible-1))==0);total+=vals[__builtin_ctzll(possible)];++one;}
 }
 assert(one>=1);if(r==5)assert(one==4||one==6);
 minsum=min(minsum,total);
 if(total<104){++smallsum;int c=actual_residual(W,B);minactual=min(minactual,c);assert(c>=104);}
}
void choose_B(const vector<int>& W,const vector<int>& vals,const vector<int>& S,int i,vector<int>& B){
 if(B.size()==7){check_B(W,vals,B);return;}
 for(;i+(7-(int)B.size())<=(int)S.size();++i){B.push_back(S[i]);choose_B(W,vals,S,i+1,B);B.pop_back();}
}
void evaluate(){
 ++tested;vector<int> basis=rootbasis,cols(16);int off=0;
 for(int i=0;i<(int)part.size();++i){cols[off]=blockpar[i];off+=part[i]+1;}
 for(int p=0;p<(1<<k);++p)for(int j=0;j<mult[p];++j)cols[off++]=p;
 assert(off==16);
 for(int j=0;j<k;++j){
  int a=0;for(int i=0;i<16;++i)if(cols[i]>>j&1)a|=1<<i;
  assert(pc(a)%2==0);basis.push_back(fold(a));
 }
 if(rank2(basis)!=r)return;
 vector<int> W(1<<r),Q(1<<r),vals(1<<r);int actual=0;
 for(int a=1;a<(1<<r);++a){
  W[a]=W[a&(a-1)]^basis[__builtin_ctz((unsigned)a)];
  int w=pc(W[a]);Q[a]=(w/2)&1;actual+=(w==2||w==14);
 }
 if(actual!=rootcount)return;++spaces;
 for(int a=0;a<(1<<r);++a)vals[a]=K4[pc(W[a])/2];
 for(int j=1;j<(1<<r);j*=2)for(int a=0;a<(1<<r);a+=2*j)for(int i=a;i<a+j;++i){int x=vals[i],y=vals[i+j];vals[i]=x+y;vals[i+j]=x-y;}
 for(int& x:vals){assert(x%(1<<r)==0&&x>=0);x/=(1<<r);}
 bool prepared=false;
 for(int lam=0;lam<(1<<r);++lam){
  if(vals[lam]>=threshold)continue;++lows;
  vector<int> S,T;for(int a=1;a<(1<<r);++a)if(Q[a]^(pc(a&lam)&1))S.push_back(a);
  if(S.size()<6||rank2(S)<r)continue;
  for(int a:S)T.push_back(a^S[0]);if(rank2(T)<r)continue;++feasible;
  if(!prepared){prep_allow(Q);prepared=true;}vector<int> B={0};choose_B(W,vals,S,0,B);
 }
}
void parities(int i,int accum){
 if(i+1==(int)part.size()){blockpar[i]=accum;evaluate();return;}
 for(int p=0;p<(1<<k);++p){blockpar[i]=p;parities(i+1,accum^p);}
}
void compositions(int i,int remaining,int pxor){
 if(i+1==(1<<k)){mult[i]=remaining;parities(0,pxor^((remaining&1)?i:0));return;}
 for(int a=0;a<=remaining;++a){mult[i]=a;compositions(i+1,remaining-a,pxor^((a&1)?i:0));}
}
void partition(int remaining,int maxv){
 if(!remaining){
  outside=16;rootcount=0;rootbasis.clear();int off=0;
  for(int p:part){int a=p+1;outside-=a;rootcount+=a*(a-1)/2;for(int j=1;j<a;++j)rootbasis.push_back(fold((1<<off)^(1<<(off+j))));off+=a;}
  compositions(0,outside,0);return;
 }
 for(int p=min(remaining,maxv);p>=1;--p){part.push_back(p);partition(remaining-p,p);part.pop_back();}
}
int main(){
 small_bounds();prep_closed();
 for(r=4;r<=5;++r)for(l=(r==4?1:2);l<=r;++l){
  k=r-l;threshold=r==4?104:26;tested=spaces=lows=feasible=subsets=smallsum=0;partition(l,l);
  cout<<"r="<<r<<" l="<<l<<" generated="<<tested<<" spaces="<<spaces<<" low="<<lows<<" feasible="<<feasible<<" subsets="<<subsets<<" fallback="<<smallsum<<" minactual="<<minactual<<" minsum="<<minsum<<endl;
 }
 cout<<"PASS: exceptional ranks certify residual >= 104; smallest fallback residual "<<minactual<<'\n';
}
