// Agent 97: exact short-geodesic bounds by two-sided sampling.
#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using I=long long;
constexpr int MAX=14;
I C2(I n){return n*(n-1)/2;}
I C3(I n){return n*(n-1)*(n-2)/6;}
I Hcap(int a){I z=0;for(int i=0;i<=a;i++)z=max(z,I(i)*(2+a-i+2*((a-i)/2)*((a-i+1)/2)));return z;}
I Fcap(int a){I z=0;for(int i=0;i<=a;i++)z=max(z,I(i)*((a-i)/2)*((a-i+1)/2));return z;}
I K(int n){I p=1;int k=n%3==0?(n-6)/3:n%3==1?(n-10)/3:(n-8)/3;for(int i=0;i<k;i++)p*=3;return (n%3==0?121*p+66*k-9:n%3==1?529*p+66*k+31:253*p+66*k+11)/4;}
I tri[MAX+1][MAX+1],quad4[MAX+1][MAX+1],quad5[MAX+1][MAX+1];
int a,cnt[16],H,id[4][4];
vector<int> types, common[6], ex1[6],ex2[6];
vector<pair<int,int>> dis[6];
struct Tr {vector<int> x,u,v;};
vector<Tr> tr;
int sum(const vector<int>&xs){int s=0;for(int x:xs)s+=cnt[x];return s;}
void eval3(){
  I p=0,m=0;
  for(int t=0;t<8;t++)m+=cnt[t]*__builtin_popcount(unsigned(t));
  for(int c=0;c<3;c++)for(int d=c+1;d<3;d++){
    int i=0,x=0,y=0,z=0;
    for(int u=0;u<8;u++){
      bool u1=u>>c&1,u2=u>>d&1;
      if(u1&&u2)i+=cnt[u];
      else if(u1){x+=cnt[u];for(int v=0;v<8;v++)if((v>>d&1)&&!(v>>c&1)&&!(u&v))z+=cnt[u]*cnt[v];}
      else if(u2)y+=cnt[u];
    }
    p+=I(i)*(2+x+y+2*z);
  }
  for(int b=3;b<=MAX;b++)tri[a][b]=max(tri[a][b],b*m+C2(b)*p);
}
void gen3(int k,int left){
 if(k==7){cnt[k]=left;eval3();return;}
 for(cnt[k]=0;cnt[k]<=left;cnt[k]++)gen3(k+1,left-cnt[k]);
}
void eval4(){
  for(int j=0;j<6;j++)if((H>>j&1)&&!sum(common[j]))return;
  I p=0,q=0,m=0;
  for(int t:types)m+=cnt[t]*__builtin_popcount(unsigned(t));
  for(int j=0;j<6;j++){
    int i=sum(common[j]);if(!i)continue;
    int x=sum(ex1[j]),y=sum(ex2[j]),d=0;
    for(auto [u,v]:dis[j])d+=cnt[u]*cnt[v];
    p+=I(i)*(2+x+y+2*d);
  }
  for(const auto&t:tr)q+=I(sum(t.x))*sum(t.u)*sum(t.v);
  for(int b=4;b<=MAX;b++){
    I val=3*b*m+2*C2(b)*p;
    quad4[a][b]=max(quad4[a][b],val);
    quad5[a][b]=max(quad5[a][b],val+3*C3(b)*q);
  }
}
void gen4(int k,int left){
 if(k==(int)types.size()-1){cnt[types[k]]=left;eval4();return;}
 for(cnt[types[k]]=0;cnt[types[k]]<=left;cnt[types[k]]++)gen4(k+1,left-cnt[types[k]]);
}
int permH(int h,const vector<int>&p){
 int v=0;for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)if(h>>id[i][j]&1)v|=1<<id[p[i]][p[j]];
 return v;
}
void make4(){
 if(a>10)for(int b=4;b<=MAX;b++)quad4[a][b]=quad5[a][b]=4*tri[a][b];
 for(H=0;H<(a<=10?64:63);H++){
   vector<int> p={0,1,2,3};bool canonical=true;
   do{if(permH(H,p)<H)canonical=false;}while(next_permutation(p.begin(),p.end()));
   if(!canonical)continue;
   types.clear();tr.clear();fill(cnt,cnt+16,0);
   for(int t=0;t<16;t++){
     bool ok=true;for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)
       if((t>>i&1)&&(t>>j&1)&&!(H>>id[i][j]&1))ok=false;
     if(ok)types.push_back(t);
   }
   for(int c=0;c<4;c++)for(int d=c+1;d<4;d++){
    int j=id[c][d];common[j].clear();ex1[j].clear();ex2[j].clear();dis[j].clear();
    for(int t:types){
      bool u=t>>c&1,v=t>>d&1;
      if(u&&v)common[j].push_back(t);else if(u)ex1[j].push_back(t);else if(v)ex2[j].push_back(t);
    }
    for(int t:ex1[j])for(int v:ex2[j])if(!(t&v))dis[j].push_back({t,v});
   }
   for(int c=0;c<4;c++)for(int d=0;d<4;d++)for(int e=0;e<4;e++){
    if(c==d||d==e||c==e||(H>>id[c][e]&1)||!(H>>id[c][d]&1)||!(H>>id[d][e]&1))continue;
    Tr t;
    int bad=(1<<e);
    for(int f=0;f<4;f++)if(f!=e&&(H>>id[f][e]&1))bad|=1<<f;
    for(int v:types){
      if((v>>c&1)&&!(v&bad))t.x.push_back(v);
      if((v>>c&1)&&(v>>d&1))t.u.push_back(v);
      if((v>>d&1)&&(v>>e&1))t.v.push_back(v);
    }
    tr.push_back(t);
   }
   gen4(0,a);
 }
}
// Returns 12 times a bound on m+p+q for one side; for D=4 omit q.
I side(int a,int b,int D){
 I res=12*(I(a)*b+C2(b)*Hcap(a)+(D==5?C3(b)*Fcap(a):0));
 if(a<=MAX&&b<=MAX){
   if(b>=3&&D==4)res=min(res,4*tri[a][b]);
   if(b>=4)res=min(res,D==4?quad4[a][b]:quad5[a][b]);
 }
 return res;
}
I side3(int a,int b){
 if(b<2)return 2LL*a*b;
 I z=0;
 for(int i=0;i<=a;i++)z=max(z,I(b-1)*i*(2+a-i)+a+i);
 return b*z;
}
int main(){
 int z=0;for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)id[i][j]=id[j][i]=z++;
 for(a=1;a<=MAX;a++){gen3(0,a);make4();}
 for(int n=11;n<=24;n++){
   I best3=0,best4=0,best5=0;
   for(int a=1;a<=n/2;a++){
     int b=n-a;
     best3=max(best3,4LL*n+side3(a,b)+side3(b,a));
     best4=max(best4,24LL*n+side(a,b,4)+side(b,a,4));
     best5=max(best5,24LL*n+side(a,b,5)+side(b,a,5));
   }
   cout<<n<<" K="<<K(n)<<" d3="<<best3/4<<" d4="<<best4/24<<" d5="<<best5/24<<"\n";
   assert(best3<4*K(n));
   if(n>=16)assert(best4<24*K(n));
   if(n>=17)assert(best5<24*K(n));
 }
}
