// Split-conic wing classification and triple-transversal central profile over F17.
#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <vector>
using namespace std;
constexpr int p=17;
int md(int x){x%=p;return x<0?x+p:x;}
int pw[17][10],inv[17];
int main(){
 for(int s=0;s<p;s++){pw[s][0]=1;for(int a=1;a<10;a++)pw[s][a]=md(pw[s][a-1]*s);for(int t=1;t<p;t++)if(md(s*t)==1)inv[s]=t;}
 vector<vector<int>> Ds={{0},{0,0},{0,1},{0,0,0},{0,0,1},{0,1,1}};for(int t=2;t<p;t++)Ds.push_back({0,1,t});
 for(auto roots:Ds){
  vector<int>S,D;for(int s=0;s<p;s++){int d=1;for(int r:roots)d=md(d*(s-r));if(d){S.push_back(s);D.push_back(d);}}
  int n=S.size(),count=0;
  for(int a=-1;a<p;a++){
   vector<int>T,weights;for(int i=0;i<n;i++){int s=S[i],l=a<0?1:md(s-a);if(l){T.push_back(s);weights.push_back(md(D[i]*l));}}
   int m=T.size();int vec[6]{};unsigned last=0;
   for(unsigned i=1;i<(1u<<m);i++){
    unsigned gray=i^(i>>1),d=gray^last;int k=__builtin_ctz(d),sign=(gray&d)?1:-1;for(int b=0;b<6;b++)vec[b]=md(vec[b]+sign*weights[k]*pw[T[k]][b]);last=gray;
    if((gray&1)||any_of(vec,vec+6,[](int a){return a;}))continue;
    int n1=__builtin_popcount(gray),n2=m-n1;if(n1+(n-m)>12||n2+(n-m)>12)continue;
    count++;assert(roots.size()<=2);if(roots.size()==2)assert(a==-1);
    vector<int> centers=roots;if(roots.size()==1&&a>=0)centers.push_back(a);
    bool ok=false;for(int r:centers)for(int e:{1,16}){bool yes=true;for(int j=0;j<m;j++)if(bool(gray>>j&1)!=(pw[md(T[j]-r)][8]==e))yes=false;if(yes)ok=true;}assert(ok);
   }
  }
  assert(count==(roots.size()==1?34:roots.size()==2?(roots[0]==roots[1]?1:2):0));
  cout<<"D roots=";for(int r:roots)cout<<r<<",";cout<<" split profiles="<<count<<" PASS\n";
 }
 int tested=0,surv=0;for(int a=0;a<p;a++)for(int b=a;b<p;b++)for(int c=b;c<p;c++)for(int d=c;d<p;d++){
  tested++;int S[9]{3};for(int j=1;j<=8;j++)S[j]=md(pw[a][j]+pw[b][j]+pw[c][j]+pw[d][j]-inv[2]);
  int q[4]{1};for(int k=1;k<=3;k++){int t=0;for(int i=0;i<k;i++)t+=q[i]*S[k-i];q[k]=md(-t*inv[k]);}
  bool ok=true;for(int k=4;k<=7;k++){int t=0;for(int i=0;i<=3;i++)t+=q[i]*S[k-i];if(md(t))ok=false;}if(!ok)continue;
  surv++;assert(a==6&&b==7&&c==11&&d==12);assert(q[1]==7&&q[2]==7&&q[3]==1);int delta=0;for(int i=0;i<=3;i++)delta+=q[i]*S[8-i];assert(md(delta)==1);
 }
 assert(tested==4845&&surv==1);cout<<"central triple profiles="<<tested<<" survivors="<<surv<<" delta8=1 PASS\n";
}
