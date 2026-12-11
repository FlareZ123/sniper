// Exact finite checks for the F17 mass-221 excess-12 reduction.
// g++ -O3 -std=c++17 DirectionGap12.cpp -o check && ./check
#include <bits/stdc++.h>
using namespace std;
using U=uint32_t;using W=uint64_t;
int mod(int a){a%=17;return a<0?a+17:a;}
int iv[17],bc[18][18];const vector<int>C={1,4,13,16};
bool inC(int x){return find(C.begin(),C.end(),x)!=C.end();}
int marginal(int x,int y){int n=!inC(y);for(int c:C)n+=c*x%17==y;return n;}
void residue(){W n=0,ok=0;for(int a=0;a<17;a++)for(int b=0;b<17;b++)for(int c=0;c<17;c++)for(int d=0;d<17;d++)for(int e=0;e<17;e++){
 int sum=0,h[17]{};for(int t=0;t<17;t++){int r=mod(a+t*(b+t*(c+t*(d+t*e))));h[r]++;sum+=r;}n++;
 if(sum<34||sum>85||(sum-34)%17)continue;int k=(sum-34)/17,cost=0;for(int r=16;r>=14;r--){int j=min(k,h[r]);k-=j;cost+=(17-r)*j;}if(!k&&cost<=3){ok++;assert(a==2&&!b&&!c&&!d&&!e);}}
 assert(n==1419857&&ok==1);cout<<"residue polynomials "<<n<<" feasible "<<ok<<"\n";
}
using Triple=array<int,3>;using Slice=vector<int>;
struct Solver{
 int cap[5][17]{},pr[289][5]{};Slice chosen;vector<Slice>solutions;W nodes=0;bool first;
 Solver(Triple d,int x,bool stop):first(stop){for(int y=0;y<17;y++){cap[0][y]=cap[1][y]=marginal(x,y);for(int j=2;j<5;j++)cap[j][y]=1;}for(int p=0;p<289;p++){int y=p/17,z=p%17;pr[p][0]=y;pr[p][1]=z;for(int j=2;j<5;j++)pr[p][j]=mod(y+d[j-2]*z);}}
 bool dfs(int left){nodes++;if(!left){for(auto&r:cap)for(int v:r)assert(!v);auto a=chosen;sort(a.begin(),a.end());assert(a.size()==17&&adjacent_find(a.begin(),a.end())==a.end());solutions.push_back(a);return first;}
  vector<int> available[5][17];for(int p=0;p<289;p++){bool ok=true;for(int j=0;j<5;j++)if(!cap[j][pr[p][j]])ok=false;if(ok)for(int j=0;j<5;j++)available[j][pr[p][j]].push_back(p);}
  int bj=-1,bv=-1,best=INT_MAX;for(int j=0;j<5;j++)for(int v=0;v<17;v++)if(cap[j][v]){int k=cap[j][v],l=available[j][v].size();assert(l<=17);if(l<k)return false;if(bc[l][k]<best){best=bc[l][k];bj=j;bv=v;}}assert(bj>=0);
  int k=cap[bj][bv];auto&cells=available[bj][bv];auto rec=[&](auto&&self,int at,int need)->bool{if(!need)return dfs(left-k);for(int i=at;i+need<=(int)cells.size();i++){int p=cells[i];bool ok=true;for(int j=0;j<5;j++)if(!cap[j][pr[p][j]])ok=false;if(!ok)continue;for(int j=0;j<5;j++)cap[j][pr[p][j]]--;chosen.push_back(p);bool done=self(self,i+1,need-1);chosen.pop_back();for(int j=0;j<5;j++)cap[j][pr[p][j]]++;if(done)return true;}return false;};return rec(rec,0,k);
 }
};
void cyclic(){set<Triple>seen;vector<Triple>reps,good;int types[]={0,2,3,6};W nodes=0,enumerated=0;
 for(int i=1;i<17;i++)for(int j=i+1;j<17;j++)for(int k=j+1;k<17;k++){Triple d={i,j,k};if(seen.count(d))continue;reps.push_back(d);for(int c:C)for(bool sw:{false,true}){auto e=d;for(int&v:e)v=mod(c*(sw?iv[v]:v));sort(e.begin(),e.end());seen.insert(e);}}
 assert(reps.size()==77&&seen.size()==560);
 for(auto d:reps){bool ok=true;for(int x:types){Solver s(d,x,true);s.dfs(17);nodes+=s.nodes;if(s.solutions.empty()){ok=false;break;}}if(ok)good.push_back(d);}
 assert((good==vector<Triple>{{1,2,15},{2,6,14}}));cout<<"cyclic reps "<<reps.size()<<" coverage "<<seen.size()<<" decision nodes "<<nodes<<"\n";
 W tested=0,survived=0;for(auto d:good){map<int,vector<Slice>>opts;for(int x:types){Solver s(d,x,false);s.dfs(17);sort(s.solutions.begin(),s.solutions.end());assert(adjacent_find(s.solutions.begin(),s.solutions.end())==s.solutions.end());opts[x]=s.solutions;enumerated+=s.nodes;cout<<"slopes "<<d[0]<<","<<d[1]<<","<<d[2]<<" x "<<x<<" options "<<s.solutions.size()<<" nodes "<<s.nodes<<"\n";}
  vector<int>xs;vector<vector<Slice>>alls;for(int x=0;x<17;x++)if(!inC(x)){xs.push_back(x);bool found=false;for(int rep:types)for(int c:C)if(!found&&mod(rep*c)==x){found=true;vector<Slice>ls;for(auto a:opts[rep]){for(int&p:a)p=17*mod(c*(p/17))+mod(c*(p%17));ls.push_back(a);}alls.push_back(ls);}assert(found);}
  int yz[17][17]{};W local=0,pass=0;auto combine=[&](auto&&self,int i)->void{if(i==(int)xs.size()){local++;for(int y=0;y<17;y++)for(int z=0;z<17;z++)if(yz[y][z]!=(inC(y)?0:marginal(y,z)))return;pass++;return;}for(auto&a:alls[i]){for(int p:a)yz[p/17][p%17]++;self(self,i+1);for(int p:a)yz[p/17][p%17]--;}};combine(combine,0);tested+=local;survived+=pass;cout<<"global combinations "<<local<<" valid "<<pass<<"\n";}
 assert(tested==514&&survived==0);cout<<"all combinations "<<tested<<" valid "<<survived<<" enumeration nodes "<<enumerated<<"\n";
}
int main(){for(int a=1;a<17;a++)for(int b=1;b<17;b++)if(a*b%17==1)iv[a]=b;for(int i=0;i<18;i++)for(int j=0;j<=i;j++)bc[i][j]=(j==0?1:bc[i-1][j-1]+bc[i-1][j]);residue();cyclic();}
