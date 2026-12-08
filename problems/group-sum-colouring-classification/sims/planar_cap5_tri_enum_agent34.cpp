#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <set>
#include <string>
#include <unordered_set>
#include <vector>
using namespace std;
using R = vector<vector<int>>;
string rooted(const R& g,int u,int v,int sign){
 int n=g.size(),lab[32],vert[32],parent[32];fill(lab,lab+n,-1);lab[u]=0;vert[0]=u;parent[0]=v;int m=1;string code;code.reserve(7*n);
 for(int k=0;k<m;k++){
  int x=vert[k],d=g[x].size(),i=0;while(g[x][i]!=parent[k])++i;
  code.push_back(char(d));
  for(int z=0;z<d;z++){
   int y=g[x][(i+sign*z+d)%d];
   if(lab[y]==-1){lab[y]=m;vert[m]=y;parent[m]=x;m++;}
   code.push_back(char(lab[y]));
  }
 }
 assert(m==n);return code;
}
string canon(const R& g){
 int d=99,nd=99; for(auto&x:g)d=min(d,(int)x.size());
 for(int u=0;u<(int)g.size();u++)if(g[u].size()==d)for(int v:g[u])nd=min(nd,(int)g[v].size());
 string best;
 for(int u=0;u<(int)g.size();u++)if(g[u].size()==d)for(int v:g[u])if(g[v].size()==nd)for(int sign:{1,-1}){
  auto s=rooted(g,u,v,sign); if(best.empty()||s<best)best=move(s);
 }
 return best;
}
R decode(const string& s){R g;int i=0;while(i<(int)s.size()){int d=s[i++];vector<int>a;for(int z=0;z<d;z++)a.push_back(s[i++]);g.push_back(move(a));}return g;}
R split(const R& g,int u,int i,int j){
 R h=g;int n=g.size(),d=g[u].size(),a=g[u][i],b=g[u][j];h.push_back({});
 for(int k=i;k<=j;k++)h[n].push_back(g[u][k]); h[n].push_back(u);
 h[u].clear();for(int k=j;k<d;k++)h[u].push_back(g[u][k]);for(int k=0;k<=i;k++)h[u].push_back(g[u][k]);h[u].push_back(n);
 for(int k=i+1;k<j;k++){auto& r=h[g[u][k]];*find(r.begin(),r.end(),u)=n;}
 auto& ra=h[a];ra.insert(find(ra.begin(),ra.end(),u),n);auto& rb=h[b];rb.insert(find(rb.begin(),rb.end(),u)+1,n);
 return h;
}
set<array<int,3>> faces(const R& g){set<array<int,3>> F;for(int u=0;u<(int)g.size();u++)for(int i=0;i<(int)g[u].size();i++){int v=g[u][i],w=g[u][(i+1)%g[u].size()];array<int,3>t={u,v,w};sort(t.begin(),t.end());F.insert(t);}return F;}
void verify(const R& g){int n=g.size(),de=0;for(int u=0;u<n;u++){
 auto& a=g[u];de+=a.size();assert(a.size()>=3);assert(set<int>(a.begin(),a.end()).size()==a.size());
 for(int i=0;i<(int)a.size();i++){int v=a[i],w=a[(i+1)%a.size()];assert(v!=u&&w!=u);auto& b=g[v];auto it=find(b.begin(),b.end(),u);assert(it!=b.end());int k=it-b.begin();assert(b[(k+(int)b.size()-1)%b.size()]==w);}}
 assert(de==6*n-12);assert(faces(g).size()==2*n-4);
}
bool target14(const R& g){int d4=0,d6=0;for(auto&r:g){if(r.size()<4||r.size()>6)return false;d4+=(r.size()==4);d6+=(r.size()==6);}if(!((d4==0&&d6==2)||(d4==1&&d6==3)))return false;
 auto F=faces(g);for(auto f:F){int c6=0;for(int v:f)c6+=(g[v].size()==6);if(c6!=d6)continue;
 cerr<<"TARGET FOUND face ";for(int v:f)cerr<<v<<",";cerr<<"\n";for(auto t:F)cerr<<"("<<t[0]<<","<<t[1]<<","<<t[2]<<") ";cerr<<"\n";return true;}return false;
}
int main(){R g={{1,2,3},{0,3,2},{0,1,3},{0,2,1}};verify(g);unordered_set<string> cur{canon(g)};
 cout<<4<<" "<<cur.size()<<endl;
 for(int n=5;n<=14;n++){
  unordered_set<string> next; uint64_t cand=0,eligible=0,target=0;
  for(auto& s:cur){auto g=decode(s);for(int u=0;u<(int)g.size();u++){
   int d=g[u].size();for(int i=0;i<d;i++)for(int j=i+1;j<d;j++){
    if(n==14&&(j-i<2||d-(j-i)<2||j-i>4||d-(j-i)>4))continue;
    auto h=split(g,u,i,j);cand++;
    if(n==14){bool ok=true;int d4=0,d6=0;for(auto&r:h){if(r.size()<4||r.size()>6){ok=false;break;}d4+=(r.size()==4);d6+=(r.size()==6);}if(ok&&((d4==0&&d6==2)||(d4==1&&d6==3))){eligible++;verify(h);if(target14(h))target++;}continue;}
    next.insert(canon(h));
   }
  }}
  cout<<n<<" "<<next.size()<<" candidates="<<cand<<" eligible="<<eligible<<" target="<<target<<endl;
  if(n==11){int c=0;for(auto&s:next){auto h=decode(s);int d4=0;bool ok=true;for(auto&r:h){if(r.size()!=4&&r.size()!=5){ok=false;break;}d4+=(r.size()==4);}if(ok&&d4==1)c++;}cout<<"n11 targets "<<c<<endl;}
  cur.swap(next);
 }
}
