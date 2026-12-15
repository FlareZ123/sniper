// Exact bounded replay of the set identity and Chu's inequality.
// Run: g++ -O3 -std=c++17 replay_agent131.cpp -o replay && ./replay 10 14
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <vector>
using namespace std;
int main(int argc,char**argv){
  int D=argc>1?atoi(argv[1]):10,N=argc>2?atoi(argv[2]):14;
  long long cases=0,half=0,noncoprime=0,overlap=0,separated=0;
  for(int a=1;a<=D;a++)for(int b=1;b<=D;b++)
  for(int n=0;n<=N;n++)for(int m=0;m<=N;m++){
    int na=n*a,mb=m*b,L=na+mb+2*(a+b)+3,off=2*L;
    vector<int> P(4*L+1),Q(P.size()),R(P.size()),U(P.size()),V(P.size()),C(P.size());
    int ep=0;
    for(int c=0;c<=na+2*(a+b)+1;c++){
      ++ep; int d=2*c+mb-na;
      for(int i=0;i<=2*n;i++)P[off+a*i]=ep;
      for(int j=0;j<=2*m;j++)R[off+2*c+b*j]=ep;
      for(int i=-n;i<=n;i++)U[off+a*i]=ep;
      for(int j=-m;j<=m;j++)V[off+b*j]=ep;
      for(int i=0;i<=n;i++)for(int j=0;j<=m;j++){
        Q[off+c+a*i+b*j]=ep;
        C[off+c-a*i+b*j]=ep;
      }
      int sum=0,diff=0,loss=0,asym=0,inter=0;
      for(int z=-L;z<=2*L;z++){
        int k=off+z;
        bool p=P[k]==ep,q=Q[k]==ep,r=R[k]==ep;
        sum+=p||q||r;
        if(z<=L){
          bool u=U[k]==ep,v=V[k]==ep,cp=C[k]==ep,cn=C[off-z]==ep;
          diff+=u||v||cp||cn;
          loss+=u&&v&&!cp;
          asym+=cp&&!cn&&!u&&!v;
          bool vd=z-d>=-L&&z-d<=L&&V[off+z-d]==ep;
          inter+=u&&vd&&!cp;
        }
      }
      if(diff-sum!=asym+inter-loss||sum>diff){
        fprintf(stderr,"FAIL a=%d b=%d n=%d m=%d c=%d S=%d D=%d M=%d N=%d L=%d\n",a,b,n,m,c,sum,diff,asym,inter,loss);return 1;
      }
      cases++;
      if(c<=na)overlap++;else separated++;
    }
  }
  printf("PASS %lld exact cases; overlap %lld separated %lld\n",cases,overlap,separated);
}
