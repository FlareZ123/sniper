// Exact normalized reflection boundary theorem, eight half-labels.
// g++ -std=c++20 -O3 reflection_boundary8_agent57.cpp -o boundary8
// ./boundary8 1 8000 0 ; ...; ./boundary8 1 8000 40000
// args: all permutations (1), cap accepted permutations (0 unlimited), skip lexicographic permutations
#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using Mask=uint32_t;
int r=8,R[10],B[10],rp[10],bp[10],d[10],full;
int pop(Mask x){return popcount(x);}
using Bits=__uint128_t;
Bits signAllowed[1<<8];
Bits ALL=~Bits(0);
Bits allowed(Mask S){
 int a[8],b[8];fill(a,a+r,-1);fill(b,b+r,-1);
 for(int c=0;c<2;c++){
  const int*C=c?B:R; const int*p=c?bp:rp;int*mat=c?b:a;
  int x[8],k=0;for(int i=0;i<r;i++)if(S>>C[i]&1)x[k++]=C[i];
  for(int j=0;j+1<k;j+=2)if(p[x[j]]==p[x[j+1]])return 0;
  for(int j=1;j+1<k;j+=2)mat[x[j]]=x[j+1],mat[x[j+1]]=x[j];
 }
 Bits z=ALL;Mask V=S;
 while(V){int x=countr_zero(V);Mask K=1u<<x;int p=0;bool cyc=true;
  int Q[8]={x},n=1;for(int j=0;j<n;j++){int y=Q[j];p^=d[y];if(a[y]<0||b[y]<0)cyc=false;for(int w:{a[y],b[y]})if(w>=0&&!(K>>w&1)){K|=1u<<w;Q[n++]=w;}}
  V^=K;if(cyc&&p){z&=signAllowed[K];if(!z)return 0;}
 }
 return z;
}
void fullorder(const int*C,const int*p,int sign,int *L,int *H){for(int i=0;i<r;i++){int x=C[i],z=x+((sign>>x)&1)*r;L[i]=z;L[2*r-1-i]=(z+r)%(2*r);H[i]=p[x];H[2*r-1-i]=p[x]^1;}}
bool oddClass(Mask S,const int*L,const int*H){if(!S||!(pop(S)&1))return false;int first=-1,last=-1;for(int i=0;i<2*r;i++)if(S>>L[i]&1){if(first<0)first=H[i];else if(last==H[i])return false;last=H[i];}return first==last;}
bool split2(Mask S,const int*L,const int*H,const int*L2,const int*H2,Mask &U){int a[16],b[16],ma[16],mb[16];fill(a,a+2*r,-1);fill(b,b+2*r,-1);int *adj[2]={a,b},*mark[2]={ma,mb};
 for(int c=0;c<2;c++){const int*O=c?L2:L;const int*P=c?H2:H;int x[16],p[16],k=0;for(int i=0;i<2*r;i++)if(S>>O[i]&1){x[k]=O[i];p[k++]=P[i];}int phase=-1;for(int i=0;i<k;i++){int z=1^p[i]^p[(i+1)%k]^(i==k-1);if(z){if(phase>=0&&phase!=(i&1))return false;phase=i&1;}}assert(phase>=0);for(int i=phase;i<k;i+=2){int j=(i+1)%k,z=1^p[i]^p[j]^(i==k-1);adj[c][x[i]]=x[j];adj[c][x[j]]=x[i];mark[c][x[i]]=mark[c][x[j]]=z;}}
 int col[16];fill(col,col+2*r,-1);U=0;for(Mask T=S;T;T&=T-1){int x=countr_zero(T);if(col[x]>=0)continue;int Q[16]={x},n=1;col[x]=0;for(int j=0;j<n;j++){int y=Q[j];for(int c=0;c<2;c++){int w=adj[c][y],z=col[y]^mark[c][y];if(col[w]<0){col[w]=z;Q[n++]=w;}else if(col[w]!=z)return false;}}}for(int x=0;x<2*r;x++)if(col[x]==1)U|=1u<<x;assert(U&&U!=S);return true;}
bool arbitrary4(int sign,int &method){int L[16],H[16],L2[16],H2[16];fullorder(R,rp,0,L,H);fullorder(B,bp,sign,L2,H2);Mask F=(1u<<(2*r))-1,U;
 // Two singleton classes and exact signed split of the remainder.
 for(int x=0;x<2*r;x++)for(int y=x+1;y<2*r;y++){Mask S=F^(1u<<x)^(1u<<y);if(split2(S,L,H,L2,H2,U)){assert(oddClass(U,L,H)&&oddClass(U,L2,H2)&&oddClass(S^U,L,H)&&oddClass(S^U,L2,H2));method=1;return true;}}
 // One singleton and one triple, then exact residual split.
 vector<Mask> tri; for(int x=0;x<2*r;x++)for(int y=x+1;y<2*r;y++)for(int z=y+1;z<2*r;z++){Mask A=(1u<<x)|(1u<<y)|(1u<<z);if(oddClass(A,L,H)&&oddClass(A,L2,H2))tri.push_back(A);}
 for(Mask A:tri)for(Mask T=F^A;T;T&=T-1){Mask D=T&-T,S=F^A^D;if(split2(S,L,H,L2,H2,U)){assert(oddClass(U,L,H)&&oddClass(U,L2,H2)&&oddClass(S^U,L,H)&&oddClass(S^U,L2,H2));method=2;return true;}}
 for(size_t i=0;i<tri.size();i++)for(size_t j=i+1;j<tri.size();j++)if(!(tri[i]&tri[j])){Mask S=F^tri[i]^tri[j];if(split2(S,L,H,L2,H2,U)){assert(oddClass(U,L,H)&&oddClass(U,L2,H2)&&oddClass(S^U,L,H)&&oddClass(S^U,L2,H2));method=3;return true;}}
 // General exhaustive four-part partition (never needed in the full replay).
 vector<Mask> adm[16];for(Mask S=1;S<=F;S++)if(pop(S)&1&&pop(S)<=2*r-3&&oddClass(S,L,H)&&oddClass(S,L2,H2))adm[countr_zero(S)].push_back(S);
 for(Mask A:adm[0]){Mask X=F^A;int y=countr_zero(X);for(Mask D:adm[y])if((D&X)==D&&D!=X){Mask S=X^D;if(S&&split2(S,L,H,L2,H2,U)){assert(oddClass(U,L,H)&&oddClass(U,L2,H2)&&oddClass(S^U,L,H)&&oddClass(S^U,L2,H2));method=4;return true;}}}
 return false;
}
bool connected(){int a[8],b[8];for(int i=0;i<r;i+=2){a[R[i]]=R[i+1];a[R[i+1]]=R[i];b[B[i]]=B[i+1];b[B[i+1]]=B[i];}Mask S=0;int x=0;do{S|=1u<<x;x=a[x];S|=1u<<x;x=b[x];}while(x!=0);return S==Mask(full);}
int main(int argc,char**argv){bool allPerms=argc>1&&atoi(argv[1]);uint64_t cap=argc>2?strtoull(argv[2],0,10):0;uint64_t skip=argc>3?strtoull(argv[3],0,10):0;full=(1<<r)-1;iota(R,R+r,0);iota(B,B+r,0);
 for(int K=0;K<=full;K++)for(int s=0;s<128;s++)if(pop(K&(s<<1))&1)signAllowed[K]|=Bits(1)<<s;
 uint64_t nperm=0,acceptedPerm=0,types=0,allByGroups=0,uncovered=0,by2singleton=0,byGeneral=0,by3=0,byExact=0,bad=0;auto begin=chrono::steady_clock::now();do{nperm++;if(nperm<=skip)continue;if(!allPerms&&!connected())continue;acceptedPerm++;
  for(int rf=0;rf<8;rf++){int p=0;for(int i=0;i<r;i++){rp[R[i]]=p;if(i+1<r)p^=(i%2==0?1:((rf>>(i/2))&1));}
   for(int bf=0;bf<8;bf++){p=0;for(int i=0;i<r;i++){bp[B[i]]=p;if(i+1<r)p^=(i%2==0?1:((bf>>(i/2))&1));}for(int x=0;x<r;x++)d[x]=rp[x]^bp[x];
    types++;Bits Z=0;
    for(Mask U=1;U<Mask(full);U+=2)if(pop(U)&1){Bits a=allowed(U);if(a){Z|=a&allowed(full^U);if(Z==ALL)break;}}
    if(Z==ALL){allByGroups++;continue;}
    Bits T=~Z;while(T){uint64_t low=(uint64_t)T;int s=low?countr_zero(low):64+countr_zero((uint64_t)(T>>64));T&=T-1;uncovered++;int method=0;if(!arbitrary4(s<<1,method)){bad++;cerr<<"BAD perm=";for(int i=0;i<r;i++)cerr<<B[i]<<",";cerr<<" rf="<<rf<<" bf="<<bf<<" sign="<<(s<<1)<<"\n";return 1;}if(method==1)by2singleton++;else if(method==2)byGeneral++;else if(method==3)by3++;else byExact++;}
   }
  }
  if(acceptedPerm%5000==0)cerr<<"progress "<<acceptedPerm<<" types="<<types<<" uncovered="<<uncovered<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-begin).count()<<"\n";
  if(cap&&acceptedPerm>=cap)break;
 }while(next_permutation(B,B+r));
 cout<<"r=8 skip="<<skip<<" nperm="<<nperm<<" acceptedPerm="<<acceptedPerm<<" types="<<types<<" allByGroups="<<allByGroups<<" normalizedSigns="<<types*128<<" uncovered="<<uncovered<<" by2singleton="<<by2singleton<<" byGeneral="<<byGeneral<<" by3="<<by3<<" byExact="<<byExact<<" bad="<<bad<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-begin).count()<<"\n";
}
