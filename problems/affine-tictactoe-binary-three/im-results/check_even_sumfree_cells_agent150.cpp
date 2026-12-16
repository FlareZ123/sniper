// Exact rational incidence-certificate checker for dimension-six sum-free matchings.
// No external LP/MIP solver is needed. All enumeration and inequalities are integer.
#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <vector>
#include <numeric>
using namespace std;
constexpr int N=256;
int om(int x){int o[4]={0,2,3,1},v=0;for(int i=0;i<4;i++)v|=o[x>>(2*i)&3]<<(2*i);return v;}
int sc(int a,int x){return a==0?0:a==1?x:a==2?om(x):x^om(x);}
using Line=array<int,4>;using Plane=array<int,16>;using Sig=array<int,9>;
int pairidx(int a,int b){if(a>b)swap(a,b);int ans[5][5]={{0}};ans[2][2]=0;ans[2][3]=1;ans[2][4]=2;ans[3][3]=3;ans[3][4]=4;ans[4][4]=5;return ans[a][b];}
vector<Line> lines2;
int line2[16][16];
vector<array<int,6>> tris2;
vector<Sig> sigs;
map<Sig,int> sigids;
int sigmask[65536];
void prep_sigs(){
 set<Line> ls;
 for(int x=0;x<16;x++)for(int y=x+1;y<16;y++){int d=om(x^y);Line l{x,y,x^d,y^d};sort(l.begin(),l.end());ls.insert(l);}
 lines2.assign(ls.begin(),ls.end());assert(lines2.size()==20);
 for(int i=0;i<20;i++)for(int x:lines2[i])for(int y:lines2[i])if(x!=y)line2[x][y]=i;
 for(int x=0;x<16;x++)for(int y=x+1;y<16;y++)for(int z=y+1;z<16;z++)if(line2[x][y]!=line2[x][z])tris2.push_back({x,y,z,line2[x][y],line2[x][z],line2[y][z]});
 assert(tris2.size()==480);
 fill(begin(sigmask),end(sigmask),-1);
 vector<Sig> temp(65536);
 int lm[20];for(int i=0;i<20;i++){lm[i]=0;for(int x:lines2[i])lm[i]|=1<<x;}
 for(int m=0;m<65536;m++){
  int s=popcount((unsigned)m);if(s<3||s>8)continue;
  int r[20],cnt[5]={};for(int i=0;i<20;i++){r[i]=popcount((unsigned)(m&lm[i]));cnt[r[i]]++;}
  Sig g{};for(auto a:tris2)if(((m>>a[0])&(m>>a[1])&(m>>a[2])&1)){g[pairidx(r[a[3]],r[a[4]])]++;g[pairidx(r[a[3]],r[a[5]])]++;g[pairidx(r[a[4]],r[a[5]])]++;}
  if(accumulate(g.begin(),g.begin()+6,0)==0)continue;
  for(int j=2;j<=4;j++)g[j+4]=(s-j)*cnt[j];
  temp[m]=g;sigids[g]=0;
 }
 int i=0;for(auto&[g,v]:sigids){v=i++;sigs.push_back(g);}
 assert(sigs.size()==31);
 for(int m=0;m<65536;m++)if(accumulate(temp[m].begin(),temp[m].begin()+6,0))sigmask[m]=sigids.at(temp[m]);
}
int planeDir[N][N];
vector<Plane> dirs;
int dirbasis[400][2];
vector<array<int,256>> pointcoords;
int planeid[400][256];
int lineDir[N];
void prep_planes(){
 map<Plane,int> di;
 for(int v=1;v<N;v++)for(int w=1;w<N;w++)if(w!=v&&w!=om(v)&&w!=(v^om(v))){
  Plane p;for(int a=0;a<4;a++)for(int b=0;b<4;b++)p[4*a+b]=sc(a,v)^sc(b,w);
  sort(p.begin(),p.end());
  if(!di.count(p)){int i=dirs.size();di[p]=i;dirs.push_back(p);dirbasis[i][0]=v;dirbasis[i][1]=w;}
  planeDir[v][w]=di[p];
 }
 assert(dirs.size()==357);
 for(int i=0;i<(int)dirs.size();i++){
  fill(begin(planeid[i]),end(planeid[i]),-1);
  int v=dirbasis[i][0],w=dirbasis[i][1];
  for(int x=0;x<N;x++)if(planeid[i][x]<0){
   int id=pointcoords.size();array<int,256> a;a.fill(-1);
   for(int s=0;s<4;s++)for(int t=0;t<4;t++){int y=x^sc(s,v)^sc(t,w);a[y]=4*s+t;planeid[i][y]=id;}
   pointcoords.push_back(a);
  }
 }
 assert(pointcoords.size()==5712);
 for(int x=1;x<N;x++)lineDir[x]=min({x,om(x),x^om(x)});
}
using Cell=array<int,34>; // first 3 line counts, remaining 31 plane signatures
map<Cell,uint64_t> cells;
uint64_t total=0;
void analyze(const array<int,8>&p){
 int dir[8][8],pid[56],np=0;Cell c{};
 for(int i=0;i<8;i++)for(int j=i+1;j<8;j++){
  int v=p[i]^p[j];dir[i][j]=dir[j][i]=lineDir[v];
  int a=p[i]^om(v),b=p[j]^om(v);
  int ia=find(p.begin(),p.end(),a)-p.begin(),ib=find(p.begin(),p.end(),b)-p.begin();
  int n=2+(ia<8)+(ib<8);
  // Count each line once by earliest two indices.
  if((ia==8||ia>j)&&(ib==8||ib>j))c[n-2]++;
 }
 for(int i=0;i<8;i++)for(int j=i+1;j<8;j++)for(int k=j+1;k<8;k++)if(dir[i][j]!=dir[i][k]){
  int d=planeDir[p[i]^p[j]][p[i]^p[k]],id=planeid[d][p[i]];
  if(find(pid,pid+np,id)!=pid+np)continue;
  pid[np++]=id;
  int m=0;for(int x:p){int y=pointcoords[id][x];if(y>=0)m|=1<<y;}
  int s=sigmask[m];assert(s>=0);c[3+s]++;
 }
 assert(c[0]+3*c[1]+6*c[2]==28);
 cells[c]++;total++;
}
void choose(int rank,int pos,int start,array<int,8>&p,const vector<int>&cand){
 if(pos==8){analyze(p);return;}
 for(int i=start;i<=(int)cand.size()-(8-pos);i++){p[pos]=cand[i];choose(rank,pos+1,i+1,p,cand);}
}
void verify_dual(){
 constexpr long long D=4800;
 constexpr array<long long,46> y{
 45111,17,0,179,-98,0,17,0,732,0,-102,0,
 -6432,-19224,-51,-363,-2604,-2250,-9696,-11214,-5571,-5565,-18147,-16821,-10890,-188,-1719,-15744,-10041,-10125,-4698,-15744,-14418,-7503,-17070,-4374,-4704,-15744,-510,-9882,-8220,-12264,-1020,0,2403,6132};
 int vertices=0;
 for(int a=0;a<32;a++)for(int b=0;b<=15;b++){
  int r=31-a-2*b;if(r<0||r%3||a<b+4)continue;int c=r/3;array<int,3> v{a,b,c},g{a,2*b,3*c};
  long long lhs=12*y[0]+12*y[10]*(b+3*c);
  for(int i=0;i<3;i++)for(int j=i;j<3;j++){
   int m=i==j?g[i]*(g[i]-1)/2-v[i]*(i+1)*i/2:g[i]*g[j];
   lhs+=12*y[1+pairidx(i+2,j+2)]*m;
  }
  for(int i=0;i<3;i++)lhs+=y[7+i]*(12/(i+2))*(32-i-2)*v[i]-y[43+i]*(84/(i+2))*v[i];
  assert(lhs<=D*(6*a+4*b));vertices++;
 }
 // Rank-three planes have at most four points; only these signatures.
 set<int> rank3;
 for(int m=0;m<65536;m++)if(popcount((unsigned)m)<=4&&sigmask[m]>=0)rank3.insert(sigmask[m]);
 assert(rank3.size()==3);
 int planes=0;
 for(int j=0;j<(int)sigs.size();j++)for(int rank=3;rank<=4;rank++){
  if(rank==3&&!rank3.count(j))continue;
  auto s=sigs[j];long long lhs=0;
  for(int i=0;i<9;i++)lhs-=y[1+i]*s[i];
  int triples=accumulate(s.begin(),s.begin()+6,0)/3;
  lhs+=(rank==3?y[10]*triples:0)-(rank==3?3:1)*y[12+j];
  assert(lhs<=0);planes++;
 }
 for(auto&[c,n]:cells){long long lhs=y[11];for(int i=0;i<31;i++)lhs+=y[12+i]*c[3+i];for(int i=0;i<3;i++)lhs+=y[43+i]*c[i];assert(lhs<=0);}
 long long rhs=32*y[0]+992*y[10]+124*y[11];
 assert(rhs*50==13983*D);
 assert(rhs>278*D); // 2(U-B) > 278, so U-B>=140.
 assert(vertices==55&&planes==34);
 cout<<"PASS exact dual, "<<vertices<<" vertex types, "<<planes<<" rank-plane types, "<<cells.size()<<" cell signatures; 2(U-B)>=13983/50\n";
}
int main(){
 prep_sigs();prep_planes();
 for(int rank=2;rank<=4;rank++){
  array<int,8> p{};for(int i=0;i<rank;i++)p[i+1]=1<<(2*i);
  vector<int> cand;for(int x=0;x<(1<<(2*rank));x++)if(find(p.begin(),p.begin()+rank+1,x)==p.begin()+rank+1)cand.push_back(x);
  choose(rank,rank+1,0,p,cand);
  cout<<"rank "<<rank<<" cumulative "<<total<<" signatures "<<cells.size()<<endl;
 }
 assert(total==3093047&&cells.size()==143);verify_dual();
}
