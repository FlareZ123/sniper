#include <bits/stdc++.h>
using namespace std;
const int INF=10000;
using Vec=vector<short>;
struct Hash { size_t operator()(Vec const& v)const{size_t h=0; for(auto x:v)h=h*1000003+x;return h;} };
struct Node{Vec v,sig;int i,k,j,l;};
int d,p,D,M;
int ix(int a,int b){return a*(D+1)+b+1;}
vector<pair<int,int>> states;
Vec base(){Vec v(M,INF);v[ix(0,-1)]=1;v[ix(D,0)]=0;return v;}
Vec mergep(Vec const& a, Vec const& b){Vec c(M,INF);for(auto [x,y]:states){int c1=a[ix(x,y)];if(c1==INF)continue;for(auto [u,v]:states){int c2=b[ix(u,v)];if(c2==INF)continue;int u1=min(D,u+1),v1=v<0?-1:v+1;if(v1>d||x+u1<=p)continue;int y1=y;if(y>=0&&y+u1<=d)y1=-1;if(v1>=0&&v1+x<=d)v1=-1;int i=ix(min(x,u1),max(y1,v1));c[i]=min<int>(c[i],c1+c2);}}return c;}
Vec sig(Vec const& v){Vec s;for(int a=1;a<=D;a++){for(int b=-1;b<=d;b++){if(b==0)continue;int best=INF;for(auto [x,y]:states)if(x+a>p&&(y<0||y+a<=d)&&(b<0||x+b<=d))best=min<int>(best,v[ix(x,y)]);s.push_back(best);}}return s;}
bool ge(Vec const& a, Vec const& b){for(int i=0;i<(int)a.size();i++)if(a[i]<b[i])return false;return true;}
vector<vector<Node>> T;
string tree(int n,int i){auto &v=T[n][i];if(n==1)return "()";string a=tree(v.i,v.k),b=tree(v.j,v.l);a.pop_back();return a+b+")";}
int main(int argc,char**argv){d=atoi(argv[1]);p=atoi(argv[2]);int N=atoi(argv[3]);D=d+1;M=(D+1)*(D+1);for(int a=0;a<=D;a++)for(int b=-1;b<=d;b++)if(b<0||a+b>d)states.push_back({a,b});T.resize(N+1);T[1].push_back({base(),sig(base()),0,0,0,0});for(int n=2;n<=N;n++){
  unordered_set<Vec,Hash> seen;auto &L=T[n];long long tested=0;
  for(int i=1;i<n;i++)for(int k=0;k<(int)T[i].size();k++)for(int l=0;l<(int)T[n-i].size();l++){
   auto v=mergep(T[i][k].v,T[n-i][l].v);auto s=sig(v);tested++;if(!seen.insert(s).second)continue;
   bool bad=false;for(auto &u:L)if(ge(u.sig,s)){bad=true;break;}if(bad)continue;
   for(int a=(int)L.size()-1;a>=0;a--)if(ge(s,L[a].sig)){L[a]=move(L.back());L.pop_back();}
   L.push_back({move(v),move(s),i,k,n-i,l});
  }
  int best=-1,ind=0;for(int i=0;i<(int)L.size();i++){int g=INF;for(auto [a,b]:states)if(b<0)g=min<int>(g,L[i].v[ix(a,b)]);if(g>best){best=g;ind=i;}}
  double bound=(n-2*sqrt(n)+d+1)/d;
  cout<<n<<" "<<L.size()<<" tested="<<tested<<" distinct="<<seen.size()<<" gamma="<<best<<" bound="<<bound<<endl;
  if(best>bound+1e-8){cout<<"COUNTEREXAMPLE "<<tree(n,ind)<<endl;return 0;}
 }
}
