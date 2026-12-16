#include <array>
#include <algorithm>
#include <iostream>
#include <vector>
#include <cstdint>
using namespace std;
constexpr int R=4;
using Vec=array<int,R>;using Mat=array<Vec,R>;
struct Candidate{Vec c,r,adjc;};
long long tested=0,exts=0,nodes=0,nonSing=0;
int det(const Mat& B,int remrow=-1,int remcol=-1){
    vector<int> rows,cols;for(int i=0;i<R;i++){if(i!=remrow)rows.push_back(i);if(i!=remcol)cols.push_back(i);}int n=rows.size(),ans=0;
    do{int s=1,p=1;for(int i=0;i<n;i++){p*=B[rows[i]][cols[i]];for(int j=0;j<i;j++)if(cols[j]>cols[i])s=-s;}ans+=s*p;}while(next_permutation(cols.begin(),cols.end()));return ans;
}
int dot(const Vec&a,const Vec&b){int d=0;for(int i=0;i<R;i++)d+=a[i]*b[i];return d;}
vector<Candidate> v;vector<vector<int>> edges;
bool dfs(vector<int>&chosen,const vector<int>&options,int target){
  ++nodes;if((int)chosen.size()>=target)return true;
  if((int)(chosen.size()+options.size())<target)return false;
  for(int j=0;j<(int)options.size();j++){
    if((int)(chosen.size()+options.size()-j)<target)return false;
    int a=options[j];bool ok=true;
    for(int b:chosen)for(int c:chosen)if(edges[a][b]==1&&edges[b][c]==1&&edges[c][a]==1)ok=false;
    if(!ok)continue;
    vector<int> next;for(int k=j+1;k<(int)options.size();k++){int b=options[k];if(edges[a][b]>=0)next.push_back(b);}
    chosen.push_back(a);if(dfs(chosen,next,target))return true;chosen.pop_back();
  }return false;
}
int main(int argc,char**argv){
  int target=argc>1?atoi(argv[1]):5;
  vector<pair<int,int>> pairs;for(int i=0;i<R;i++)for(int j=i+1;j<R;j++)pairs.push_back({i,j});int bound=1;for(auto p:pairs)bound*=5;
  for(int mask=0;mask<bound;mask++){
    Mat B{};for(int i=0;i<R;i++)B[i][i]=1;int z=mask;
    for(auto[i,j]:pairs){int a=z%5;z/=5;if(a==1)B[i][j]=1;if(a==2)B[i][j]=-1;if(a==3)B[j][i]=1;if(a==4)B[j][i]=-1;}
    bool ok=true;for(int i=0;i<R;i++)for(int j=0;j<R;j++)for(int k=0;k<R;k++)if(i!=j&&j!=k&&k!=i&&B[i][j]&&B[j][k]&&B[k][i])ok=false;if(!ok)continue;
    int d=det(B);if(!d)continue;nonSing++;
    Mat adj{};for(int i=0;i<R;i++)for(int j=0;j<R;j++)adj[i][j]=((i+j)%2?-1:1)*det(B,j,i);
    v.clear();int lim=1;for(int i=0;i<R;i++)lim*=5;
    for(int m=0;m<lim;m++){
      Candidate q{};int w=m;for(int i=0;i<R;i++){int a=w%5;w/=5;if(a==1)q.c[i]=1;if(a==2)q.c[i]=-1;if(a==3)q.r[i]=1;if(a==4)q.r[i]=-1;}
      for(int i=0;i<R;i++)q.adjc[i]=dot(adj[i],q.c);
      if(dot(q.r,q.adjc)!=d)continue;
      bool ok=true;for(int i=0;i<R;i++)for(int j=0;j<R;j++)if(q.r[i]&&B[i][j]&&q.c[j])ok=false;
      if(ok)v.push_back(q);
    }
    exts+=v.size();int n=v.size();edges.assign(n,vector<int>(n,-1));
    for(int i=0;i<n;i++)for(int j=i+1;j<n;j++){
      int a=dot(v[i].r,v[j].adjc),b=dot(v[j].r,v[i].adjc);
      if((a&&a!=d&&a!=-d)||(b&&b!=d&&b!=-d)||(a&&b))continue;
      bool ok=true;for(int k=0;k<R;k++)if((a&&v[j].r[k]&&v[i].c[k])||(b&&v[i].r[k]&&v[j].c[k]))ok=false;
      if(ok){edges[i][j]=!!a;edges[j][i]=!!b;}
    }
    vector<int> opts,chosen;for(int i=0;i<n;i++)opts.push_back(i);
    if(dfs(chosen,opts,target)){
      cout<<"FOUND mask "<<mask<<" determinant "<<d<<" candidates "<<n<<"\n";
      for(int i=0;i<R;i++){for(int j=0;j<R;j++)cout<<B[i][j]<<" ";for(int j:chosen)cout<<v[j].c[i]<<" ";cout<<"\n";}
      for(int i:chosen){for(int x:v[i].r)cout<<x<<" ";for(int j:chosen)cout<<dot(v[i].r,v[j].adjc)/d<<" ";cout<<"\n";}
      return 0;
    }
    tested++;
  }
  cout<<"NOT FOUND target "<<target<<" blocks "<<tested<<" nonSing "<<nonSing<<" candidates "<<exts<<" nodes "<<nodes<<"\n";
}
