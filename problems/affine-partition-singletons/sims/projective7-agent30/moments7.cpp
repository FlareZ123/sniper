#include <bits/stdc++.h>
using namespace std;
constexpr int Q=17;int inv[17];int md(int x){x%=17;return x<0?x+17:x;}
using V=vector<int>;using Mat=vector<V>;using Pt=array<int,2>;using Six=array<int,6>;
int root(Pt a,Pt b){int da=md(a[0]-b[0]),db=md(a[1]-b[1]);return da?md(-db*inv[da]):17;}
int key(vector<int> r){sort(r.begin(),r.end());int c=0;for(int x:r)c=c*18+x;return c;}
struct Prof{int mark;array<int,17> z;};
map<pair<int,int>,vector<Prof>> P;
struct Result{int rank;Mat ker;};
Result nullspace(Mat M,int n){int r=0;V pivot;for(int j=0;j<n;j++){int t=r;while(t<(int)M.size()&&M[t][j]==0)t++;if(t==(int)M.size())continue;swap(M[r],M[t]);int v=inv[M[r][j]];for(int k=j;k<n;k++)M[r][k]=md(M[r][k]*v);for(int i=0;i<(int)M.size();i++)if(i!=r&&M[i][j]){int z=M[i][j];for(int k=j;k<n;k++)M[i][k]=md(M[i][k]-z*M[r][k]);}pivot.push_back(j);r++;}Mat K;for(int j=0;j<n;j++)if(find(pivot.begin(),pivot.end(),j)==pivot.end()){V a(n);a[j]=1;for(int k=0;k<r;k++)a[pivot[k]]=md(-M[k][j]);K.push_back(a);}return {r,K};}
Six canon(const array<Pt,6>&p){Six best;best.fill(290);for(int i=0;i<6;i++)for(int j=0;j<6;j++)if(i!=j){int a=md(p[j][0]-p[i][0]),b=md(p[j][1]-p[i][1]);int c=inv[a?a:b];Six x;for(int k=0;k<6;k++)x[k]=17*md((p[k][0]-p[i][0])*c)+md((p[k][1]-p[i][1])*c);sort(x.begin(),x.end());best=min(best,x);}return best;}
int main(int argc,char**argv){for(int i=1;i<17;i++)for(int j=1;j<17;j++)if(i*j%17==1)inv[i]=j;
 ifstream f(argv[1]);int id,A,m,n;string r,g;int masks[10];while(f>>id>>A>>m>>r>>n){masks[id]=A;V v;for(char c:r)v.push_back(c-'a');int k=key(v);while(n--){f>>g;Prof pr{};pr.mark=m;int j=0;for(int x=0;x<17;x++)if(!(A>>x&1)&&x!=m)pr.z[x]=g[j++]-'a';assert(j==(int)g.size());P[{id,k}].push_back(pr);}}
 ifstream geo(argv[2]);set<pair<int,Six>> seen;long long nGeo[2]{},nTuples[2]{},nSurv[2]{},nFull[2]{};map<tuple<int,int,int>,long long> dist;while(geo>>id>>A){Six p;for(int &x:p)geo>>x;array<Pt,6> xy;for(int i=0;i<6;i++)xy[i]={p[i]/17,p[i]%17};bool con=true;for(int i=2;i<6;i++)if(root(xy[0],xy[i])!=root(xy[0],xy[1]))con=false;
 if(argc>3&&string(argv[3])=="noncon"&&con)continue; if(argc>3&&string(argv[3])=="con"&&!con)continue;
 p=canon(xy);if(!seen.insert({id,p}).second)continue;for(int i=0;i<6;i++)xy[i]={p[i]/17,p[i]%17};nGeo[con]++;V S;array<int,17> W{};for(int x=0;x<17;x++)if(!(A>>x&1)){S.push_back(x);W[x]=1;for(int t=0;t<17;t++)if(A>>t&1)W[x]=md(W[x]*(x-t));}
 vector<pair<int,int>> crosses;array<vector<Prof>*,6> profiles;for(int i=0;i<6;i++){V r;for(int j=0;j<6;j++)if(i!=j)r.push_back(root(xy[i],xy[j]));profiles[i]=&P.at({id,key(r)});}
 int Y[6][17]{};int mult[17][17]{};for(int x:S)for(int i=0;i<6;i++){Y[i][x]=md(xy[i][0]*x+xy[i][1]);mult[x][Y[i][x]]++;}for(int x:S)for(int y=0;y<17;y++)if(mult[x][y]>1)crosses.push_back({x,y});int N=6+crosses.size();
 vector<pair<int,int>> tests;for(int u=0;u<=8;u++)for(int k=0;k<=8-u;k++)tests.push_back({u,k});int M=tests.size();
 vector<Mat> cols(6);for(int i=0;i<6;i++)for(auto &prof:*profiles[i]){V a;for(auto [u,k]:tests){int sum=0;for(int x:S)if(mult[x][Y[i][x]]==1){assert(x!=prof.mark);int v=W[x]*prof.z[x]%17;for(int j=0;j<u;j++)v=v*x%17;for(int j=0;j<k;j++)v=v*Y[i][x]%17;sum+=v;}a.push_back(md(sum));}cols[i].push_back(a);}
 Mat mat(M,V(N));for(int j=0;j<(int)crosses.size();j++){auto [x,y]=crosses[j];for(int row=0;row<M;row++){auto [u,k]=tests[row];int v=W[x];for(int h=0;h<u;h++)v=v*x%17;for(int h=0;h<k;h++)v=v*y%17;mat[row][6+j]=v;}}
 array<int,6> choice;auto rec=[&](auto&&self,int i)->void{if(i==6){nTuples[con]++;auto res=nullspace(mat,N);bool ok=true;for(int j=0;j<6;j++){bool some=false;for(auto &v:res.ker)some|=v[j]!=0;if(!some){ok=false;break;}}if(ok){nSurv[con]++;dist[{con,(int)res.ker.size(),(int)crosses.size()}]++;cout<<id<<" "<<A<<" "<<con<<" "<<crosses.size();for(int x:p)cout<<" "<<x;for(int j:choice)cout<<" "<<j;cout<<" "<<res.ker.size();for(auto &v:res.ker){cout<<" ";for(int a:v)cout<<char('a'+a);}cout<<"\n";}return;}for(int k=0;k<(int)cols[i].size();k++){choice[i]=k;for(int j=0;j<M;j++)mat[j][i]=cols[i][k][j];self(self,i+1);}};rec(rec,0);
 }
 cerr<<"geo noncon/con "<<nGeo[0]<<" "<<nGeo[1]<<" tuples "<<nTuples[0]<<" "<<nTuples[1]<<" survivors "<<nSurv[0]<<" "<<nSurv[1]<<"\n";for(auto [t,n]:dist){auto [con,d,c]=t;cerr<<"dist "<<con<<" "<<d<<" "<<c<<" "<<n<<"\n";}
}
