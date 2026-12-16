// Exact rational lower bound on critical four-point facet integrals.
// A99's three independent facet types, plus the parallel double-double type.
// Ordered-simplex parametrizations cover each region up to null boundaries.
// Quadratic Bernstein majorants and Jensen supply a certified lower sum.
#include <array>
#include <algorithm>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <string>
#include <vector>
using namespace std;
using I=__int128_t;
using A=array<int,4>;
struct V { A x,y; };
using S=array<V,5>;
using Edge=array<int,2>;
using Child=array<Edge,5>;
vector<Child> children;
int L=4, num=5, den=2;
constexpr int HINGES=6;
long long nodes=0, leaves=0;
string dec(I x){if(x==0)return "0";string s;while(x){s.push_back('0'+x%10);x/=10;}reverse(s.begin(),s.end());return s;}
// Standard ordered simplex vertices: v_j has j final ones.
// Freudenthal triangulation at mesh 1/2: 16 equal-volume children.
void make_children(){
 for(int k=0;k<=4;k++){
  A z;for(int i=0;i<4;i++)z[i]=i>=4-k;
  A p={0,1,2,3};do{
   A rank;for(int i=0;i<4;i++)rank[p[i]]=i;
   bool ok=true;for(int i=0;i<3;i++)if(z[i]==z[i+1]&&rank[i]<rank[i+1])ok=false;
   if(!ok)continue;
   Child C;A q=z;
   for(int j=0;j<5;j++){
    array<int,5> w={2-q[3],q[3]-q[2],q[2]-q[1],q[1]-q[0],q[0]};
    int n=0;for(int i=0;i<5;i++)for(int s=0;s<w[i];s++)C[j][n++]=i;
    if(n!=2)abort();
    if(j<4)q[p[j]]++;
   }
   children.push_back(C);
  }while(next_permutation(p.begin(),p.end()));
 }
 if(children.size()!=16)abort();
}
V rows(int t,int a,int b,int c,int d,int M){
 V v;
 if(t<2)v.x={M,-a,-b,a+b-M};
 else v.x={a,M-a,-b,b-M};
 if(t==0)v.y={-c,M,-d,c+d-M};
 else if(t==1||t==3)v.y={c,M-c,-d,d-M};
 else v.y={c,-d,M-c,d-M};
 return v;
}
// All initial simplices use row denominator 2; initial volume units 1/384.
// t=0: (a,1-b,1-c,d) with a<=1-b, a<=1-c, d<=1-c.
// t=1A: (a,1-b,c,d) with c<=a<=1-b.
// t=1B: (a,c,v,d) ordered, b=d-v; v=d-b. Reflected C has same integral.
// t=2: 16 reflections into [0,1/2]^4 and 24 order chambers; classify interior.
// t=3: (c,U,W,D) ordered; a=c+1-U,b=1-D+W,d=1-D. Four orientations.
struct Init { int type,weight; S s; };
vector<Init> initial(){
 vector<Init> out;A p={0,1,2,3};
 do{
  A rank;for(int i=0;i<4;i++)rank[p[i]]=i;
  for(int t=0;t<2;t++){
   bool good=t==0?(rank[0]<rank[1]&&rank[0]<rank[2]&&rank[3]<rank[2]):(rank[2]<rank[0]&&rank[0]<rank[1]);
   if(!good)continue;S s;A z={0,0,0,0};
   for(int j=0;j<5;j++){
    s[j]=rows(t,z[0],2-z[1],t==0?2-z[2]:z[2],z[3],2);
    if(j<4)z[p[3-j]]=2;
   }
   out.push_back({t,16,s});
  }
  for(int mask=0;mask<16;mask++){
   A z;for(int i=0;i<4;i++){z[i]=rank[i]+1;if(mask>>i&1)z[i]=10-z[i];}
   int a=z[0],b=z[1],c=z[2],d=z[3];
   bool good=max(b,d)>min(a,c)&&!(a+c<=10&&a<=b&&c<=d&&b+d>=10);
   if(!good)continue;S s;z={0,0,0,0};
   for(int j=0;j<5;j++){
    A w=z;for(int i=0;i<4;i++)if(mask>>i&1)w[i]=2-w[i];
    s[j]=rows(2,w[0],w[1],w[2],w[3],2);
    if(j<4)z[p[3-j]]=1;
   }
   out.push_back({2,1,s});
  }
 }while(next_permutation(p.begin(),p.end()));
 S s1,s3;A z={0,0,0,0};
 for(int j=0;j<5;j++){
  s1[j]=rows(1,z[0],z[3]-z[2],z[1],z[3],2);
  s3[j]=rows(3,z[0]+2-z[1],2-z[3]+z[2],z[0],2-z[3],2);
  if(j<4)z[3-j]=2;
 }
 out.push_back({1,32,s1});out.push_back({3,64,s3});
 int w[4]={};for(auto &u:out)w[u.type]+=u.weight;
 if(w[0]!=80||w[1]!=96||w[2]!=256||w[3]!=64)abort();
 return out;
}
I visit(const S& s,int depth){
 ++nodes;int M=2<<depth;
 long long es=0;int emin=4*M*M,emax=0,common=4095;
 // Degree-2 Bernstein coefficients times 2*M^2:
 // diagonal: 2 det(x_i,y_i); off diagonal: det(x_i,y_j)+det(x_j,y_i).
 for(int i=0;i<5;i++)for(int j=i;j<5;j++){
  array<int,12> v;int p=0,e=0;
  for(int a=0;a<4;a++)for(int b=a+1;b<4;b++){
   int c=s[i].x[a]*s[j].y[b]-s[i].x[b]*s[j].y[a]+s[j].x[a]*s[i].y[b]-s[j].x[b]*s[i].y[a];
   v[p++]=c;v[p++]=-c;e=max(e,abs(c));
  }
  int m=0;for(int k=0;k<12;k++)if(v[k]==e)m|=1<<k;
  common&=m;es+=e;emin=min(emin,e);emax=max(emax,e);
 }
 bool exact=common!=0;
 for(int m=1;m<=HINGES;m++)if((long long)den*m*emin<(long long)num*2*M*M&&(long long)den*m*emax>(long long)num*2*M*M)exact=false;
 if(exact||depth==L){
  ++leaves;I ans=0;
  for(int m=1;m<=HINGES;m++)ans+=2*max((long long)0,(long long)num*30*M*M-(long long)den*m*es);
  return ans<<(6*(L-depth));
 }
 I ans=0;for(auto &C:children){S q;
  for(int j=0;j<5;j++)for(int k=0;k<4;k++){
   q[j].x[k]=s[C[j][0]].x[k]+s[C[j][1]].x[k];
   q[j].y[k]=s[C[j][0]].y[k]+s[C[j][1]].y[k];
  }
  ans+=visit(q,depth+1);
 }
 return ans;
}
int main(int argc,char**argv){
 if(argc>1)L=atoi(argv[1]);if(argc>2)num=atoi(argv[2]);if(argc>3)den=atoi(argv[3]);
 if(L<0||L>7||num<=0||den<=0)return 2;
 make_children();auto in=initial();I D=(I)384*120*den<<6*L;
 I total=0;int mult[4]={48,96,24,12};
 for(int t=0;t<4;t++){
  nodes=leaves=0;I v=0;int cnt=0;
  for(auto &u:in)if(u.type==t){v+=u.weight*visit(u.s,0);cnt++;}
  if(t<3)total+=mult[t]*v;
  cout<<"class "<<t<<" numerator "<<dec(v)<<" denom "<<dec(D)<<" approx "<<(double)v/(double)D<<" initial "<<cnt<<" nodes "<<nodes<<" leaves "<<leaves<<endl;
  if(t==3)cout<<"I_parallel lower numerator "<<dec(12*v)<<" denom "<<dec(D)<<" approx "<<(double)(12*v)/(double)D<<endl;
 }
 cout<<"I_ind lower numerator "<<dec(total)<<" denom "<<dec(D)<<" approx "<<(double)total/(double)D<<endl;
}
