// C++20 exact girth-17 marking certificate. Input: rows emitted by structure checker.
#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <map>
#include <set>
#include <vector>
using namespace std;
using A=array<int,5>;
struct Type{A w,a;};
struct Edge{int u,v,w; auto operator<=>(const Edge&)const=default;};
struct Patch{int n; vector<Edge> e; vector<int> a;};
bool R[5][4][4];int sup[5][3][3][64];vector<int>D[5];
int state(int u,int p){return 2*(u/3)+(u%3==p);}
void init(){
 for(int l=1;l<=4;l++)for(int x=0;x<(1<<l);x++)if(!(x&(x<<1)))for(int b=0;b<2;b++)R[l][2*b+(x&1)][2*(b^((l-__builtin_popcount(x))&1))+(x>>(l-1)&1)]=true;
 for(int l=1;l<=4;l++)for(int p=0;p<3;p++)for(int q=0;q<3;q++)for(int m=0;m<64;m++)for(int u=0;u<6;u++)if(m>>u&1)for(int v=0;v<6;v++)if(R[l][state(u,p)][state(v,q)])sup[l][p][q][m]|=1<<v;
 for(int l=1;l<=4;l++){
  set<int>s;for(int e=0;e<4;e++){int m=0;for(int u=0;u<6;u++)if(R[l][state(u,0)][e])m|=1<<u;s.insert(m);}
  for(int m:s){bool min=true;for(int n:s)if(n!=m&&(n&m)==n)min=false;if(min)D[l].push_back(m);}
  bool rectangle=false;for(int m:D[l])for(int n:D[l]){bool ok=true;for(int u=0;u<6;u++)if(m>>u&1)if((sup[l][0][0][1<<u]&n)!=n)ok=false;rectangle|=ok;}assert(rectangle);
 }
 for(int l=1;l<=4;l++)for(int e:D[l])assert(any_of(D[1].begin(),D[1].end(),[&](int m){return (m&e)==m;}));
}
struct Solver{
 int n; vector<array<int,5>> e;vector<int>b;
 Solver(const Patch&p):n(p.n){vector<int>d(n);for(auto [u,v,w]:p.e)e.push_back({u,v,w,++d[u]%3,++d[v]%3});for(int i=0;i<n;i++){assert(d[i]==2||d[i]==3);if(d[i]==2)b.push_back(i);}}
 bool solve(vector<int>d){for(;;){bool ch=false;for(auto [u,v,w,p,q]:e){int x=d[u],y=d[v],yy=y&sup[w][p][q][x];if(!yy)return false;int xx=x&sup[w][q][p][yy];if(!xx)return false;if(xx!=x||yy!=y){ch=true;d[u]=xx;d[v]=yy;}}if(!ch)break;}int k=-1,mi=7;for(int i=0;i<n;i++){int c=__builtin_popcount(d[i]);if(c>1&&c<mi){k=i;mi=c;}}if(k<0)return true;for(int m=d[k];m;){int x=m&-m;m-=x;d[k]=x;if(solve(d))return true;}return false;}
};
map<pair<vector<Edge>,vector<int>>,bool>memo;long long profiles=0,patches=0;
bool universal(Patch p){for(auto&e:p.e)if(e.u>e.v)swap(e.u,e.v);sort(p.e.begin(),p.e.end());Solver S(p);vector<int>a;for(int u:S.b)a.push_back(p.a[u]);auto key=make_pair(p.e,a);if(memo.count(key))return memo[key];patches++;vector<int>d(p.n,63);auto rec=[&](auto&&self,int j)->bool{if(j==(int)S.b.size()){profiles++;return S.solve(d);}int v=S.b[j];for(int m:D[p.a[v]]){d[v]=m;if(!self(self,j+1))return false;}return true;};return memo[key]=rec(rec,0);}
bool girth(const Patch&p){for(int h=0;h<(int)p.e.size();h++){int n=p.n;vector<vector<int>>d(n,vector<int>(n,1000));for(int i=0;i<n;i++)d[i][i]=0;for(int i=0;i<(int)p.e.size();i++)if(i!=h){auto[u,v,w]=p.e[i];d[u][v]=d[v][u]=w;}for(int k=0;k<n;k++)for(int i=0;i<n;i++)for(int j=0;j<n;j++)d[i][j]=min(d[i][j],d[i][k]+d[k][j]);auto[u,v,w]=p.e[h];if(d[u][v]+w<17)return false;}return true;}
Type rotate(Type t,int i){Type r;for(int j=0;j<5;j++){r.w[j]=t.w[(i+j)%5];r.a[j]=t.a[(i+j)%5];}return r;}
Patch pent(Type t){Patch p{5,{},vector<int>(t.a.begin(),t.a.end())};for(int i=0;i<5;i++)p.e.push_back({i,(i+1)%5,t.w[i]});return p;}
bool nonempty(Type t,int i){t=rotate(t,i);Solver S(pent(t));vector<int>d(5,63);auto rec=[&](auto&&self,int j)->bool{if(j==5)return S.solve(d);for(int m:D[t.a[j]]){d[j]=m;if(!self(self,j+1))return false;}return true;};return rec(rec,2);}
vector<array<int,3>> choices(Type t,int i){vector<array<int,3>>r;for(int x=1;x<=4;x++)for(int y=1;y<=4;y++)for(int z=1;z<=4;z++)if(t.w[i]+t.a[i]+t.a[(i+1)%5]+x+y+z>=17)r.push_back({x,y,z});return r;}
bool single(Type t,int i){t=rotate(t,i);for(auto x:choices(t,0)){Patch p=pent(t);p.n=9;p.a.resize(9,1);p.e.push_back({0,5,t.a[0]});for(int j=0;j<3;j++)p.e.push_back({5+j,6+j,x[j]});p.e.push_back({8,1,t.a[1]});assert(girth(p));if(!universal(p))return false;}return true;}
// Adjacent marked hexagons share the intervening arm. Nonadjacent ones may share one exterior edge.
bool pairunion(Type t,int i,int j,array<int,3>x,array<int,3>y,int k=-1,int l=-1,int rev=0){vector<int>P(13);for(int h=0;h<13;h++)P[h]=h;int u=i,v=(i+1)%5,s=j,z=(j+1)%5;if(v==s)P[9]=8;else if(z==u)P[12]=5;else if(k>=0){P[9+l]=5+k+rev;P[10+l]=5+k+1-rev;}map<int,int>ren;int n=0;for(int h:P)if(!ren.count(h))ren[h]=n++;for(int&h:P)h=ren[h];map<pair<int,int>,int>E;bool valid=true;auto add=[&](int a,int b,int w){a=P[a];b=P[b];if(a>b)swap(a,b);if(a==b)valid=false;auto e=make_pair(a,b);if(E.count(e)&&E[e]!=w)valid=false;E[e]=w;};for(int h=0;h<5;h++)add(h,(h+1)%5,t.w[h]);add(u,5,t.a[u]);for(int h=0;h<3;h++)add(5+h,6+h,x[h]);add(8,v,t.a[v]);add(s,9,t.a[s]);for(int h=0;h<3;h++)add(9+h,10+h,y[h]);add(12,z,t.a[z]);if(!valid)return true;Patch p{n,{},vector<int>(n,1)};vector<int>d(n);for(int h=0;h<5;h++)p.a[P[h]]=t.a[h];for(auto[e,w]:E){p.e.push_back({e.first,e.second,w});d[e.first]++;d[e.second]++;}if(*max_element(d.begin(),d.end())>3||!girth(p))return true;return universal(p);}
bool pairgood(Type t,int i,int j){for(auto x:choices(t,i))for(auto y:choices(t,j)){if(!pairunion(t,i,j,x,y))return false;if((i+1)%5!=j&&(j+1)%5!=i)for(int k=0;k<3;k++)for(int l=0;l<3;l++)if(x[k]==y[l])for(int r=0;r<2;r++)if(!pairunion(t,i,j,x,y,k,l,r))return false;}return true;}
int main(){init();Type t;int rows=0,singles=0,pairs=0;while(cin>>t.w[0]){for(int j=1;j<5;j++)cin>>t.w[j];for(int j=0;j<5;j++)cin>>t.a[j];rows++;int m=0,h=0;for(int i=0;i<5;i++)if(t.w[i]<=3&&t.w[i]+t.a[i]+t.a[(i+1)%5]<=6&&nonempty(t,i)){m|=1<<i;if(single(t,i))h|=1<<i;}if(h){singles++;continue;}bool ok=false;for(int i=0;i<5&&!ok;i++)if(m>>i&1)for(int j=i+1;j<5&&!ok;j++)if(m>>j&1)if(pairgood(t,i,j))ok=true;assert(ok);pairs++;}assert(rows==291&&singles==278&&pairs==13);cout<<"PASS rows="<<rows<<" single="<<singles<<" pair="<<pairs<<" patches="<<patches<<" boundary profiles="<<profiles<<"\n";
 Type a{{2,4,4,4,4},{2,2,2,2,2}};Patch p=pent(a);p.n=10;p.a.resize(10,2);auto e=p.e;for(auto[u,v,w]:e)p.e.push_back({u+5,v+5,w});p.e.push_back({0,5,2});assert(universal(p));cout<<"PASS restricted joined pentagons\n";}
