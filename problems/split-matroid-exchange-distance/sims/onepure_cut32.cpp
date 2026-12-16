#include <algorithm>
#include <array>
#include <bit>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using Mask=uint32_t;
int n,inter,rsize;
int deficit[8];
bool P[8],R[8];
int m[8][8],col[8],outdeg[8],indeg[8];
struct Row {array<int,8> v;};
vector<Row> rows[8];
uint64_t graphs,cutpass,candpass,residual,roots;
vector<vector<int>> perms;
vector<Mask> curX,curY;
vector<Mask> getbits(Mask x){vector<Mask> b;while(x){auto y=x&-x;b.push_back(y);x-=y;}return b;}
bool conflict(Mask a,Mask b){return a!=b&&popcount(a&b)>=2;}
bool packing(const vector<Mask>&v,const vector<Mask>&w){for(auto a:v)for(auto b:w)if(conflict(a,b))return false;return true;}
struct Choice{Mask bad;vector<Mask> forb;};
vector<vector<Choice>> candidates;
vector<int> order;
vector<Choice> chosen;
// Existence, not count: branch only on bad-label choices, with exact necessary constraints.
void search(int pos){
 if(pos==(int)order.size()){
  ++roots;cout<<"ROOT "<<n<<" "<<rsize<<" "<<inter<<" X";for(auto x:curX)cout<<" "<<x;cout<<" Y";for(auto y:curY)cout<<" "<<y;cout<<" F";
  vector<Mask>f;for(auto c:chosen)f.insert(f.end(),c.forb.begin(),c.forb.end());sort(f.begin(),f.end());f.erase(unique(f.begin(),f.end()),f.end());for(auto x:f)cout<<" "<<x;cout<<"\n";return;
 }
 for(const auto&c:candidates[order[pos]]){
  bool ok=true;for(auto&d:chosen)if(!packing(c.forb,d.forb)){ok=false;break;}
  if(!ok)continue;
  chosen.push_back(c);search(pos+1);chosen.pop_back();
 }
}
void process(){
 ++graphs;
 // Exact simultaneous row relabelling within each of the four partial-status classes.
 for(auto &p:perms){
  bool smaller=false,greater=false;
  for(int i=0;i<n&&!smaller&&!greater;i++)for(int j=0;j<n;j++){
   if(m[p[i]][p[j]]<m[i][j]){smaller=true;break;}
   if(m[p[i]][p[j]]>m[i][j]){greater=true;break;}
  }
  if(smaller)return;
 }
 // All nonempty proper subcuts have defect >=2, and size 2..4 have >=3.
 for(int s=1;s<(1<<n)-1;s++){
  int k=popcount((unsigned)s);if(k==1)continue;
  int sum=0;for(int i=0;i<n;i++)if(s>>i&1)for(int j=0;j<n;j++)if(s>>j&1)sum+=m[i][j];
  if(3*k-sum<(k<=4?3:2))return;
 }
 ++cutpass;
 vector<Mask>X(n),Y(n);int b=0;
 for(int i=0;i<n;i++)for(int j=0;j<n;j++)for(int k=0;k<m[i][j];k++){auto a=Mask(1)<<b++;X[i]|=a;Y[j]|=a;}
 for(int i=0;i<n;i++)for(int k=0;k<deficit[i];k++)X[i]|=Mask(1)<<b++;
 for(int i=0;i<n;i++)if(P[i])Y[i]|=Mask(1)<<b;
 ++b;if(b!=3*n+1)abort();
 Mask ux=0,uy=0;for(auto x:X)ux|=x;for(auto y:Y)uy|=y;
 for(auto x:X)for(auto y:Y)if(x==y)return;
 vector<Mask>known=X;known.insert(known.end(),Y.begin(),Y.end());
 candidates.clear();
 for(int rev=0;rev<2;rev++){
  const auto &A=rev?Y:X,&B=rev?X:Y;
  auto up=rev?uy:ux;
  bool partial[8];for(int i=0;i<n;i++)partial[i]=P[i]||(rev&&R[i]);
  for(int i=0;i<n;i++)if(!partial[i]){
   if(B[i]&~up)abort();
   vector<Choice>opts;
   // Bad a must be unmatched or reach a partial target. Otherwise paired lemma.
   for(auto a:getbits(A[i])){
    bool allowed=true;
    for(int j=0;j<n;j++)if(!partial[j]&&(B[j]&a)){allowed=false;break;}
    if(!allowed)continue;
    vector<Mask>F;bool good=true;
    for(int h=0;h<n;h++){
     auto y=A[h]&B[i];
     if(!y)continue;
     if(popcount(y)!=1){good=false;break;} // grouped donors excluded
     auto f=(A[h]^y)|a;
     if(popcount(f)!=3||find(known.begin(),known.end(),f)!=known.end()){good=false;break;}
     for(auto q:F)if(conflict(f,q))good=false;
     if(!good)break;
     F.push_back(f);
    }
    if(good&&F.size()==3)opts.push_back({a,F});
   }
   if(opts.empty())return;
   candidates.push_back(opts);
  }
 }
 ++candpass;
 order.resize(candidates.size());iota(order.begin(),order.end(),0);
 sort(order.begin(),order.end(),[](int a,int b){return candidates[a].size()<candidates[b].size();});
 chosen.clear();curX=X;curY=Y;auto before=roots;search(0);if(roots>before)++residual;
}
void gen(int i){
 if(i==n){
  for(int j=0;j<n;j++){
   if(col[j]!=indeg[j])abort();
   if(!R[j]&&!P[j]){bool ok=false;for(int h=0;h<n;h++)if((R[h]||P[h])&&m[h][j])ok=true;if(!ok)return;}
  }
  process();return;
 }
 for(auto &row:rows[i]){
  bool ok=true;
  for(int j=0;j<n;j++){
   int v=row.v[j];
   if(v>indeg[j]-col[j]||indeg[j]-col[j]-v>n-i-1+(!P[j]?0:1)){ok=false;break;}
   if(v&&j<i&&m[j][i]&&(!P[i]&&!P[j])){ok=false;break;}
  }
  if(!ok)continue;
  // row i complete; ensure candidate incoming into full-source/full-target vertices eventually.
  for(int j=0;j<n;j++){m[i][j]=row.v[j];col[j]+=row.v[j];}
  gen(i+1);
  for(int j=0;j<n;j++){col[j]-=row.v[j];m[i][j]=0;}
 }
}
void rowrec(int i,int j,int k,Row &r){
 if(j==n){
  if(k)return;
  if(!P[i]&&!R[i]){bool ok=false;for(int j=0;j<n;j++)if(P[j]&&r.v[j])ok=true;if(!ok)return;}
  rows[i].push_back(r);return;
 }
 int mx=(i==j?0:(R[i]||P[i])&&P[j]?2:1);
 for(int v=0;v<=min(k,mx);v++){r.v[j]=v;rowrec(i,j+1,k-v,r);}
}
int main(int argc,char**argv){
 if(argc!=4){cerr<<"usage n rsize overlap\n";return 1;}
 n=atoi(argv[1]);rsize=atoi(argv[2]);inter=atoi(argv[3]);
 if(n<5||n>8||rsize<1||rsize>2||inter<0||inter>rsize)return 2;
 P[0]=P[1]=true;
 for(int i=0;i<inter;i++)R[i]=true;
 for(int i=2;i<2+rsize-inter;i++)R[i]=true;
 for(int i=0;i<n;i++){deficit[i]=R[i]?3-rsize:0;outdeg[i]=3-deficit[i];indeg[i]=3-P[i];Row r{};rowrec(i,0,outdeg[i],r);}
 // If n=8 every unmatched source occurrence is a distinct complete-row bad label.
 if(n==8&&(inter||rsize==1)){cout<<"SKIP equality excludes overlap or two deficits in one source row\n";return 0;}
 vector<int> p(n);iota(p.begin(),p.end(),0);
 do{bool ok=true;for(int i=0;i<n;i++)if(P[i]!=P[p[i]]||R[i]!=R[p[i]]){ok=false;break;}if(ok)perms.push_back(p);}while(next_permutation(p.begin(),p.end()));
 gen(0);
 cout<<"TOTAL n="<<n<<" rsize="<<rsize<<" overlap="<<inter<<" graphs="<<graphs<<" cutpass="<<cutpass<<" choices="<<candpass<<" residual="<<residual<<" roots="<<roots<<"\n";
}
