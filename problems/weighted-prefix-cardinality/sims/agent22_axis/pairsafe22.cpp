#include <vector>
#include <algorithm>
#include <cstdint>
using namespace std;
static int le[1<<16],seen[1<<16],tick=0;
static bool ready=false;
static void init(){if(ready)return;ready=true;for(int u=1;u<(1<<16);++u)le[u]=31-__builtin_clz((unsigned)u);}
static inline int cmp(int u,int v){if(le[u]<le[v])swap(u,v);int d=le[u]-le[v];if((u>>d)!=v)return 0;return (1<<d)|(u&((1<<d)-1));}
static bool add(const vector<int>& F,const vector<int>& R,int w,vector<int>&out){
 ++tick;out=R;for(int r:R)seen[r]=tick;
 auto put=[&](int u){if(!u)return true;if(u==1)return false;if(seen[u]!=tick){seen[u]=tick;out.push_back(u);}return true;};
 for(int c:F)if(!put(cmp(c,w)))return false;
 for(int r:R)if(!put(cmp(r,w)))return false;
 for(size_t h=R.size();h<out.size();++h){int r=out[h];if(!put(cmp(r,w)))return false;for(int c:F)if(!put(cmp(r,c)))return false;}
 return true;
}
extern "C" int pairsafe22(const int* F,int n,const int* V,int m,uint8_t* out){
 init();vector<int>C,R,T;for(int i=0;i<n;++i){if(!add(C,R,F[i],T))return 0;C.push_back(F[i]);R.swap(T);}
 vector<vector<int>>res(m);vector<int>valid(m);
 for(int i=0;i<m;++i)valid[i]=add(C,R,V[i],res[i]);
 C.push_back(0);
 for(int i=0;i<m;++i){out[i*m+i]=0;C[n]=V[i];for(int j=i+1;j<m;++j){bool x=valid[i]&&valid[j]&&add(C,res[i],V[j],T);out[i*m+j]=out[j*m+i]=!x;}}
 return 1;
}

// Exact triple support and heuristic residual-provenance proposals.
// Every output is checked by Python literal SP before becoming a cut.
extern "C" int triple22(const int* F,int n,const int* V,int m,const double* loss,int cap,int* out){
 init();vector<int>C,R,T,U;for(int i=0;i<n;++i){if(!add(C,R,F[i],T))return -1;C.push_back(F[i]);R.swap(T);}
 vector<vector<int>>res(m);vector<int>valid(m);for(int i=0;i<m;++i)valid[i]=add(C,R,V[i],res[i]);
 vector<uint8_t> G(m*m);C.push_back(0);
 for(int i=0;i<m;++i){C[n]=V[i];for(int j=i+1;j<m;++j)G[i*m+j]=G[j*m+i]=valid[i]&&valid[j]&&add(C,res[i],V[j],T);}
 C.push_back(0);int count=0;
 for(int i=0;i<m;++i){C[n]=V[i];for(int j=i+1;j<m;++j){if(!G[i*m+j]||loss[i]+loss[j]>=1.0)continue;C.pop_back();bool ok=add(C,res[i],V[j],T);C.push_back(V[j]);if(!ok)continue;
  for(int h=j+1;h<m;++h){if(loss[i]+loss[j]+loss[h]>=0.9999999||!G[i*m+h]||!G[j*m+h])continue;if(!add(C,T,V[h],U)){out[3*count]=i;out[3*count+1]=j;out[3*count+2]=h;if(++count==cap)return count;}}
 }}return count;
}
#include <deque>
#include <set>
#include <cmath>
struct Support {vector<int> s;double cost;};
static bool sub(const vector<int>& a,const vector<int>& b){return includes(b.begin(),b.end(),a.begin(),a.end());}
extern "C" int supports22(const int*F,int n,const int*V,int m,const double* loss,int cap,int* out,int keep,int maxsize){
 init();vector<int>C(F,F+n);C.insert(C.end(),V,V+m);int N=n+m;
 vector<int> states;bool mark[1<<16]={false};
 for(int w:C)for(int j=1;j<le[w];++j){int r=(1<<j)|(w&((1<<j)-1));if(!mark[r]){states.push_back(r);mark[r]=true;}}
 vector<vector<pair<int,int>>>edge(1<<16);for(int r:states)for(int j=0;j<N;++j){int v=cmp(r,C[j]);if(v)edge[r].push_back({v,j-n});}
 vector<vector<Support>> seenS(1<<16);deque<pair<int,Support>>Q;set<vector<int>> ans;
 auto extend=[&](Support s,int j){if(j<0)return s;auto it=lower_bound(s.s.begin(),s.s.end(),j);if(it==s.s.end()||*it!=j){s.s.insert(it,j);s.cost+=loss[j];}return s;};
 auto put=[&](int r,Support s){
  if(s.s.size()>(size_t)maxsize||s.cost>=0.9999999)return;
  if(r==1){if(!s.s.empty())ans.insert(s.s);return;}
  auto &Z=seenS[r];for(auto&t:Z)if(sub(t.s,s.s))return;
  Z.erase(remove_if(Z.begin(),Z.end(),[&](const Support&t){return sub(s.s,t.s);}),Z.end());
  auto value=[](const Support&t){return t.cost+0.000001*t.s.size();};
  if((int)Z.size()>=keep){auto it=max_element(Z.begin(),Z.end(),[&](const Support&a,const Support&b){return value(a)<value(b);});if(value(*it)<=value(s))return;Z.erase(it);}
  Z.push_back(s);Q.push_back({r,s});
 };
 for(int i=0;i<N;++i)for(int j=i+1;j<N;++j){int r=cmp(C[i],C[j]);if(r){Support s{{},0};s=extend(s,i-n);s=extend(s,j-n);put(r,s);}}
 while(!Q.empty()&&(int)ans.size()<cap){auto p=move(Q.front());Q.pop_front();int r=p.first;Support&s=p.second;
  if(none_of(seenS[r].begin(),seenS[r].end(),[&](const Support&t){return t.s==s.s;}))continue;
  for(auto [v,j]:edge[r])put(v,extend(s,j));
 }
 vector<vector<int>> sorted(ans.begin(),ans.end());sort(sorted.begin(),sorted.end(),[](auto&a,auto&b){return a.size()!=b.size()?a.size()<b.size():a<b;});
 int count=0;for(auto&s:sorted){if(count>=cap)break;out[count*(maxsize+1)]=s.size();for(int j=0;j<(int)s.size();++j)out[count*(maxsize+1)+j+1]=s[j];++count;}return count;
}
