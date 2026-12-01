// Exhaustively check repetitive SIMPLE paths, not merely bounded-length walks.
#include <bits/stdc++.h>
using namespace std;
string CODE[3]={"01123024","02214213","30412443"},
 D[3]={"0120212012102120210","1201020120210201021","2012101201021012102"};
vector<string> factors(int L){
 vector<string> W(D,D+3);
 while((int)W[0].size()<L){vector<string>Y(3);for(int i=0;i<3;i++)for(char c:W[i])Y[i]+=D[c-'0'];W=Y;}
 set<string> F;for(int a=0;a<3;a++)for(int b=0;b<3;b++)if(a!=b){
  string s=W[a]+W[b];for(int i=0;i+L<=(int)s.size();i++)F.insert(s.substr(i,L));}
 return {F.begin(),F.end()};
}
long long totalcomps=0,totalbad=0,totalstarts=0,totalends=0,filtered=0,dfsCalls=0,dfsNodes=0;
int maxspan=0,maxoverlap=0,maxcomp=0;
bool test(string w){
 string s;for(char x:w)s+=CODE[x-'0'];int n=s.size();
 vector<vector<int>>adj(n);for(int x=0;x<n;x++){
  adj[x].push_back(x^1);if(x>=2)adj[x].push_back(x-2);if(x+2<n)adj[x].push_back(x+2);}
 for(int x=0;x<n;x++)for(int y:adj[x])if(s[x]==s[y])return false;
 vector<int>seen(n*n,-1),q;vector<vector<int>>edges;
 vector<int>L,R;vector<int>ls(n),rs(n);int t=0;
 for(int a=0;a<n;a++)for(int b=0;b<n;b++)
 if(a!=b&&s[a]==s[b]&&seen[a*n+b]==-1){
  q={a*n+b};seen[a*n+b]=0;L={a};R={b};ls[a]=rs[b]=t+1;edges.assign(1,{});
  for(int k=0;k<(int)q.size();k++){
   int x=q[k]/n,y=q[k]%n;vector<int>e;
   for(int u:adj[x])for(int v:adj[y])if(u!=v&&s[u]==s[v]){
    int z=u*n+v;if(seen[z]==-1){
     seen[z]=q.size();q.push_back(z);edges.push_back({});
     if(ls[u]!=t+1){ls[u]=t+1;L.push_back(u);}
     if(rs[v]!=t+1){rs[v]=t+1;R.push_back(v);}
    }
    assert(seen[z]>=0);e.push_back(seen[z]);
   }
   edges[k]=move(e);
  }
  totalcomps++;int ma=-1,mi=n,ov=0;
  for(int x:L){ma=max(ma,x);mi=min(mi,x);ov+=rs[x]==t+1;}
  for(int y:R){ma=max(ma,y);mi=min(mi,y);}
  bool bad=false;for(int x:L)for(int y:adj[x])if(rs[y]==t+1)bad=true;
  if(bad){
   totalbad++;maxspan=max(maxspan,ma/8-mi/8+1);maxoverlap=max(maxoverlap,ov);maxcomp=max(maxcomp,(int)q.size());
   vector<int>mark(q.size(),0);int tt=0;
   for(int u=0;u<(int)q.size();u++){
    int x=q[u]/n,y=q[u]%n;bool relevant=false;
    for(int c:adj[y])if(ls[c]==t+1)relevant=true;
    if(!relevant)continue;
    totalstarts++;vector<int>q2{u};mark[u]=++tt;vector<int>ends;
    for(int i=0;i<(int)q2.size();i++){
     int v=q2[i],c=q[v]/n;bool end=false;
     for(int z:adj[y])if(c==z)end=true;
     if(end)ends.push_back(v);
     for(int j:edges[v])if(mark[j]!=tt&&q[j]/n!=y&&q[j]%n!=x){mark[j]=tt;q2.push_back(j);}
    }
    if(ends.empty()){filtered++;continue;}totalends+=ends.size();
    for(int end:ends){
     int c=q[end]/n,d=q[end]%n;
     if(x==c||y==d||x==d||y==c)continue;
     vector<int>reachable{end};vector<char>can(q.size());can[end]=1;
     for(int k=0;k<(int)reachable.size();k++){
      int v=reachable[k];
      for(int j:edges[v])if(!can[j]&&mark[j]==tt&&q[j]/n!=d&&q[j]%n!=c){can[j]=1;reachable.push_back(j);}
     }
     if(!can[u])continue;
     dfsCalls++;vector<char>used(n);used[x]=used[y]=1;
     function<bool(int)>dfs=[&](int v){
      dfsNodes++;if(v==end)return true;
      for(int j:edges[v]){if(!can[j])continue;int a1=q[j]/n,b1=q[j]%n;
       if(used[a1]||used[b1])continue;
       used[a1]=used[b1]=1;if(dfs(j))return true;used[a1]=used[b1]=0;
      }
      return false;
     };
     if(dfs(u)){cerr<<"BAD w="<<w<<" start="<<x<<","<<y<<" end="<<c<<","<<d<<"\n";return false;}
    }
   }
  }
  for(int z:q)seen[z]=-2;t++;
 }
 return true;
}
int main(int argc,char**argv){
 assert(argc==2);int L=atoi(argv[1]);assert(L>=1);
 auto F=factors(L);cerr<<"factors="<<F.size()<<"\n";
 if(L==56)assert(F.size()==330);
 int i=0;for(string w:F){if(!test(w)){cerr<<"FAIL "<<w<<"\n";return 1;}
  if(++i%25==0)cerr<<i<<"/"<<F.size()<<" comps="<<totalcomps<<" bad="<<totalbad<<" maxspan="<<maxspan<<" maxoverlap="<<maxoverlap<<" maxcomp="<<maxcomp<<" dfsCalls="<<dfsCalls<<" nodes="<<dfsNodes<<endl;}
 cout<<"PASS "<<i<<" comps="<<totalcomps<<" bad="<<totalbad<<" maxspan="<<maxspan<<" maxoverlap="<<maxoverlap<<" maxcomp="<<maxcomp<<" starts="<<totalstarts<<" filtered="<<filtered<<" ends="<<totalends<<" dfsCalls="<<dfsCalls<<" nodes="<<dfsNodes<<endl;
}
