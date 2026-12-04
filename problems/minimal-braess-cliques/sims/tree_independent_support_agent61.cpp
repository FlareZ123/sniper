#include <bits/stdc++.h>
using namespace std;
using I=__int128_t;
I mul(I a,I b){I c;if(__builtin_mul_overflow(a,b,&c)){cerr<<"OVERFLOW mul\n";exit(2);}return c;}
I sub(I a,I b){I c;if(__builtin_sub_overflow(a,b,&c)){cerr<<"OVERFLOW sub\n";exit(2);}return c;}
I add(I a,I b){I c;if(__builtin_add_overflow(a,b,&c)){cerr<<"OVERFLOW add\n";exit(2);}return c;}
long long get(){long long x;cin>>x;return x;}
int main(){
 int cases;cin>>cases;
 for(int cc=0;cc<cases;++cc){
  int gi=get(),k=get(),m=get();I S=get(),D=get(),Zmu=get(),ZA=get();
  I A[7][7]={},Q[7][7]={},v[7]={};
  for(int i=0;i<k;i++)for(int j=0;j<k;j++)A[i][j]=get();
  for(int i=0;i<k;i++)for(int j=0;j<k;j++)Q[i][j]=get();
  for(int i=0;i<k;i++)v[i]=get();
  vector<pair<int,int>> pairs;for(int i=0;i<k;i++)for(int j=i+1;j<k;j++)pairs.emplace_back(i,j);
  int E=pairs.size(),nperm=get();
  vector<array<array<uint32_t,256>,3>> tables(nperm);
  for(auto &T:tables){
   vector<int> p(E);for(auto &x:p)x=get();
   for(int a=0;a<3;a++)for(int mask=0;mask<256;mask++){
    T[a][mask]=0;for(int j=0;j<8;j++)if((mask>>j&1)&&8*a+j<E)T[a][mask]|=1u<<p[8*a+j];
   }
  }
  vector<bool> seen(1u<<E);long long reps=0,pos=0,zeros=0;uint32_t first=0;
  for(uint32_t mask=1;mask<(1u<<E);mask++){
   if(seen[mask])continue;
   seen[mask]=1;for(auto &T:tables)seen[T[0][mask&255]|T[1][(mask>>8)&255]|T[2][mask>>16]]=1;
   reps++;
   I mat[7][14]={};int p[7]={};int e=__builtin_popcount(mask),mp=m+e;
   for(int i=0;i<k;i++){for(int j=0;j<k;j++)mat[i][j]=A[i][j];mat[i][k+i]=1;}
   for(int b=0;b<E;b++)if(mask>>b&1){auto [i,j]=pairs[b];p[i]++;p[j]++;mat[i][i]+=D;mat[j][j]+=D;mat[i][j]-=D;mat[j][i]-=D;}
   I den=1;
   // Fraction-free Gauss-Jordan: final left block det(P)*I, right block adj(P).
   for(int a=0;a<k;a++){
    I pivot=mat[a][a];if(pivot<=0){cerr<<"BAD PIVOT\n";return 3;}
    for(int i=0;i<k;i++)if(i!=a){
     I coeff=mat[i][a];
     for(int j=0;j<2*k;j++)if(j!=a){
      I numer=sub(mul(pivot,mat[i][j]),mul(coeff,mat[a][j]));
      if(numer%den){cerr<<"NONEXACT\n";return 4;}
      mat[i][j]=numer/den;
     }
     mat[i][a]=0;
    }
    den=pivot;
   }
   for(int i=0;i<k;i++)if(mat[i][i]!=den){cerr<<"DIAG\n";return 5;}
   I trace=0,quad=0;
   for(int i=0;i<k;i++)for(int j=0;j<k;j++){
    I a=mat[i][k+j],w1=v[i]+D*p[i],w2=v[j]+D*p[j];
    trace=add(trace,mul(a,Q[i][j]+(i==j?D*D*p[i]:0)));
    quad=add(quad,mul(mul(w1,a),w2));
   }
   I val=sub(add(mul(den,2*mp*Zmu-ZA),mul(2*mp,trace)),quad);
   I sign=sub(mul(m,val),mul(mul(mp,D),mul(den,S)));
   if(sign>0){pos++;if(!first)first=mask;}
   if(sign==0)zeros++;
  }
  cout<<cc<<" "<<gi<<" "<<k<<" "<<reps<<" "<<pos<<" "<<zeros<<" "<<first<<endl;
 }
}
