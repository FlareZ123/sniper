// Agent35: D=5 extension of Agent74 quartic_spectrum.cpp; exact support census.
// Compile: g++ -O3 -std=c++17 -Wall -Wextra -fsanitize=undefined quintic_spectrum35.cpp -o quintic35
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <unordered_map>
#include <unordered_set>
#include <vector>
using namespace std;
using I=__int128_t; using Mask=uint64_t; using V=array<int,3>; using P=array<int,2>;
const int D=5,MAXN=12;
int fact(int x){int f=1;while(x>1)f*=x--;return f;}
int deg(V x){return x[0]+x[1]+x[2];}
int multi(V x){for(int a:x)if(a<0)return 0;return fact(deg(x))/(fact(x[0])*fact(x[1])*fact(x[2]));}
vector<V> A,B;vector<vector<int>> columns;vector<int> rhs;
constexpr int64_t SCALE=27720;
vector<int64_t> caps;
vector<Mask> rowmask;
bool screen(Mask s){
 int64_t lo[55]={},hi[55]={};
 for(Mask t=s;t;t&=t-1){int j=__builtin_ctzll(t);hi[j]=caps[j];}
 // Outward-rounded interval bounds; strict positivity rules out any zero cap.
 for(int sweep=0;sweep<4;sweep++){
  bool changed=false;
  for(int i=0;i<(int)B.size();i++){
   Mask t=s&rowmask[i];if(!t)return false;
   int64_t L=0,U=0,b=rhs[i]*SCALE;
   for(Mask a=t;a;a&=a-1){int j=__builtin_ctzll(a),c=columns[j][i];L+=c*lo[j];U+=c*hi[j];}
   if(L>b||U<b)return false;
   for(Mask a=t;a;a&=a-1){int j=__builtin_ctzll(a),c=columns[j][i];
    int64_t lower=max(lo[j],(b-U+c*hi[j])/c); // truncation toward zero is safe here (lo>=0)
    int64_t upper=min(hi[j],(b-L+c*lo[j]+c-1)/c);
    if(upper<=0||lower>upper)return false;
    if(lower!=lo[j]||upper!=hi[j])changed=true;
    lo[j]=lower;hi[j]=upper;
   }
  }
  if(!changed)break;
 }
 return true;
}
// Every minor of order <=12 uses distinct columns of the augmented matrix.
// Squared column norms: RHS 4653; degrees 1,2,3,4,5: 639,93,15,3,1.
// Product of 12 largest squared norms = 4653*639^3*93^6*15^2 < 2^88.
// Hence every minor < 2^44 in magnitude, and 13 products/sums <2^92.
bool isvertex(Mask s,const vector<int>& rows,vector<I>* sol=nullptr,I* den=nullptr){
 int k=__builtin_popcountll(s),m=rows.size();if(k>m)return false;
 I T[22][13]={};int col=0;
 for(int j=0;j<(int)A.size();j++)if(s>>j&1){for(int i=0;i<m;i++)T[i][col]=columns[j][rows[i]];col++;}
 for(int i=0;i<m;i++)T[i][k]=rhs[rows[i]];
 I last=1;
 for(int j=0;j<k;j++){
  int p=j;while(p<m&&!T[p][j])p++;if(p==m)return false;
  if(p!=j)for(int z=j;z<=k;z++)swap(T[p][z],T[j][z]);
  I pivot=T[j][j];
  for(int i=j+1;i<m;i++){
   for(int z=j+1;z<=k;z++){
    I t=T[i][z]*pivot-T[i][j]*T[j][z];assert(t%last==0);T[i][z]=t/last;
   }
   T[i][j]=0;
  }
  last=pivot;
 }
 for(int i=k;i<m;i++)if(T[i][k])return false;
 I num[13]={};
 for(int i=k-1;i>=0;i--){
  I t=last*T[i][k];for(int j=i+1;j<k;j++)t-=T[i][j]*num[j];assert(t%T[i][i]==0);
  num[i]=t/T[i][i];if(num[i]==0||(num[i]>0)!=(last>0))return false;
 }
 if(sol)sol->assign(num,num+k);
 if(den)*den=last;
 return true;
}
int cross(P a,P b,P c){return (b[0]-a[0])*(c[1]-a[1])-(b[1]-a[1])*(c[0]-a[0]);}
int multiplicity(const vector<P>& input){
 vector<P> p=input;sort(p.begin(),p.end());p.erase(unique(p.begin(),p.end()),p.end());
 assert(p.front()[0]==0);if(p.front()[1]==0)return 0;
 vector<P> h;int miny=D+1;
 for(auto x:p){if(x[1]>=miny)continue;miny=x[1];while(h.size()>=2&&cross(h[h.size()-2],h.back(),x)<=0)h.pop_back();h.push_back(x);if(x[1]==0)break;}
 assert(h.back()[1]==0);int area=0;for(int i=1;i<(int)h.size();i++)area+=h[i][0]*h[i-1][1]-h[i-1][0]*h[i][1];return area;
}
int degree(Mask s){int d=0;for(int i=0;i<(int)A.size();i++)if(s>>i&1)d=max(d,deg(A[i]));int r=d*d;for(int j=0;j<3;j++){vector<P> p;for(int i=0;i<(int)A.size();i++)if(s>>i&1)p.push_back({A[i][j],d-deg(A[i])});r-=multiplicity(p);}assert(r>0);return r;}
struct Edge{Mask mask;Mask p,q;int count;};
vector<Edge> edge(int a,int b,Mask pa,Mask pb){
 int c=3-a-b;vector<int> ids,rows;
 for(int j=0;j<(int)A.size();j++)if(A[j][c]==0)ids.push_back(j);
 for(int j=0;j<(int)B.size();j++)if(B[j][c]==0)rows.push_back(j);
 int M=ids.size(),Z=1<<M;vector<int> cover(Z);vector<Mask> actual(Z);
 for(int s=1;s<Z;s++){int i=__builtin_ctz(s);actual[s]=actual[s^(1<<i)]|(Mask(1)<<ids[i]);if(__builtin_popcount(s)<=(int)rows.size()&&(actual[s]&pa)&&(actual[s]&pb)&&isvertex(actual[s],rows))cover[s]=s;}
 for(int i=0;i<M;i++)for(int s=0;s<Z;s++)if(s>>i&1)cover[s]|=cover[s^(1<<i)];
 vector<Edge> out;for(int s=1;s<Z;s++)if(cover[s]==s&&__builtin_popcount(s)<=MAXN){Mask m=actual[s];out.push_back({m,m&pa,m&pb,__builtin_popcount(s)});}return out;
}
int main(){
 for(int a=0;a<=D;a++)for(int b=0;b<=D-a;b++)for(int c=0;c<=D-a-b;c++){V x={a,b,c};if(deg(x)>0)A.push_back(x);if(deg(x)==D)B.push_back(x);}
 assert(A.size()<64);for(V x:A){vector<int> col;for(V y:B)col.push_back(multi({y[0]-x[0],y[1]-x[1],y[2]-x[2]}));columns.push_back(col);}for(V y:B)rhs.push_back(multi(y));
 rowmask.resize(B.size());for(int j=0;j<(int)A.size();j++){
  int64_t cap=INT64_MAX;for(int i=0;i<(int)B.size();i++)if(columns[j][i]){
   rowmask[i]|=Mask(1)<<j;assert(SCALE%columns[j][i]==0);cap=min(cap,rhs[i]*SCALE/columns[j][i]);
  }caps.push_back(cap);
 }
 array<Mask,3> pure={};Mask inner=0;for(int i=0;i<(int)A.size();i++){for(int j=0;j<3;j++)if(A[i][j]==deg(A[i]))pure[j]|=Mask(1)<<i;if(A[i][0]&&A[i][1]&&A[i][2])inner|=Mask(1)<<i;}
 auto e01=edge(0,1,pure[0],pure[1]), e02=edge(0,2,pure[0],pure[2]), e12=edge(1,2,pure[1],pure[2]);
 cout<<"edge supports "<<e01.size()<<","<<e02.size()<<","<<e12.size()<<"\n"<<flush;
 // Group on pure-axis masks; then sort by mixed count, so budget prunes pairs early.
 using Groups=map<pair<Mask,Mask>,vector<Edge>>;
 auto group=[](const vector<Edge>& edges){Groups g;for(auto e:edges)g[{e.p,e.q}].push_back(e);for(auto& x:g)sort(x.second.begin(),x.second.end(),[](Edge a,Edge b){return a.count<b.count;});return g;};
 auto g01=group(e01),g02=group(e02),g12=group(e12);
 vector<vector<Mask>> candidates(MAXN+1);
 uint64_t edgeTriples=0;
 for(auto& [p,aa]:g01)for(auto& [q,bb]:g02){if(p.first!=q.first)continue;
  auto it=g12.find({p.second,q.second});if(it==g12.end())continue;auto& cc=it->second;
  int purecount=__builtin_popcountll(p.first|p.second|q.second);
  for(auto a:aa){int ac=__builtin_popcountll(a.mask&~(a.p|a.q));if(purecount+ac+bb.front().count-__builtin_popcountll(q.first|q.second)+cc.front().count-__builtin_popcountll(p.second|q.second)>MAXN)break;
   for(auto b:bb){int bc=__builtin_popcountll(b.mask&~(b.p|b.q));if(purecount+ac+bc+cc.front().count-__builtin_popcountll(p.second|q.second)>MAXN)break;
    for(auto c:cc){Mask v=a.mask|b.mask|c.mask;int k0=__builtin_popcountll(v);if(k0>MAXN)break;edgeTriples++;
     for(Mask z=inner;;z=(z-1)&inner){Mask s=v|z;int k=k0+__builtin_popcountll(z);if(k<=MAXN&&screen(s))candidates[k].push_back(s);if(!z)break;}
    }
   }
  }
 }
 cout<<"edge triples "<<edgeTriples<<"\n"<<flush;
 vector<int> rows(B.size());for(int i=0;i<(int)B.size();i++)rows[i]=i;
 unordered_set<Mask> vertices;vector<vector<Mask>> bycol(A.size());map<pair<int,int>,uint64_t> count;map<int,int> best;map<int,Mask> witness;
 for(int k=1;k<=MAXN;k++){
  auto& C=candidates[k];sort(C.begin(),C.end());assert(adjacent_find(C.begin(),C.end())==C.end());
  uint64_t vertexCount=0,feasible=0;
  for(Mask s:C){bool ok=isvertex(s,rows);if(ok){vertices.insert(s);vertexCount++;for(Mask t=s;t;t&=t-1)bycol[__builtin_ctzll(t)].push_back(s);}
   else{Mask cover=0;while(cover!=s){int bestj=-1;for(Mask t=s&~cover;t;t&=t-1){int j=__builtin_ctzll(t);if(bestj<0||bycol[j].size()<bycol[bestj].size())bestj=j;}Mask found=0;for(Mask t:bycol[bestj])if((t&s)==t){found=t;break;}if(!found)break;cover|=found;}ok=cover==s;}
   if(ok){feasible++;int n=k-1,g=degree(s);count[{n,g}]++;if(g>best[n]){best[n]=g;witness[n]=s;}}
  }
  cout<<"N="<<k<<" candidates="<<C.size()<<" vertices="<<vertexCount<<" feasible="<<feasible<<" max="<<best[k-1]<<"\n"<<flush;
 }
 cout<<"total vertices="<<vertices.size()<<"\n";
 for(auto [n,g]:best){cout<<"n="<<n<<" max="<<g<<" degree:count";for(auto [key,num]:count)if(key.first==n)cout<<" "<<key.second<<":"<<num;cout<<" witness=";for(int i=0;i<(int)A.size();i++)if(witness[n]>>i&1)cout<<A[i][0]<<A[i][1]<<A[i][2]<<",";cout<<"\n";}
}
