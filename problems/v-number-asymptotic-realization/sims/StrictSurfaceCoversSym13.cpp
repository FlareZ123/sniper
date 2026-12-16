#include <algorithm>
#include <array>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <set>
#include <vector>
using namespace std;
using U=uint32_t;using L=uint64_t;
int d;U full;vector<U> em,endpointmask,minimum;vector<vector<U>> by,trans;vector<U> reps;uint64_t visits=0,leaves=0,orbits=0;ofstream out;
U rol(U s){return ((s<<1)&full)|(s>>(d-1));}
U ror(U s){return (s>>1)|((s&1)<<(d-1));}
int pc(U s){return __builtin_popcount(s);}int low(U s){return __builtin_ctz(s);}
// All tests are necessary even for an incomplete cover. No unchosen vertices are assumed absent.
bool partial(){
 int n=reps.size();array<U,32> adj{};
 for(int i=0;i<n;++i)for(int j=0;j<i;++j)if(pc(reps[i]&reps[j])<=1){adj[i]|=1u<<j;adj[j]|=1u<<i;}
 for(int i=0;i<n;++i)for(int j=0;j<i;++j)if(adj[i]>>j&1){U z=adj[i]&adj[j];if(pc(z)+pc(reps[i]&reps[j])>2)return false;while(z){int k=low(z);z&=z-1;if(adj[k]&z)return false;}}
 for(int i=0;i<d;++i){U ids=0,ep=0;
  for(int j=0;j<n;++j)if(reps[j]>>i&1){ids|=1u<<j;if(endpointmask[reps[j]]>>i&1)ep|=1u<<j;}
  if(pc(ep)>2)return false;
  U todo=ids;
  while(todo){int j=low(todo);if(pc(adj[j]&ids)>((ep>>j&1)?1:2))return false;todo&=todo-1;}
  todo=ids;while(todo){U v=todo&-todo,seen=v,front=v;int ec=0;
   while(front){int j=low(front);front&=front-1;U neighbors=adj[j]&ids;ec+=pc(neighbors);U add=neighbors&~seen;seen|=add;front|=add;}
   int size=pc(seen);if(ec!=2*(size-1))return false;
   if(pc(ep)==2&&(seen&ep)==ep&&(size<d-3||seen!=ids))return false;
   todo&=~seen;
  }
 }
 return true;
}
void rec(U covered){
 ++visits;
 if(covered==full){++leaves;auto r=reps;sort(r.begin(),r.end());
  for(int t=1;t<2*d;++t){vector<U> v;U first=0;for(U s:r){U z=trans[t][s];v.push_back(z);if(em[z]&1)first=z;}if(first<reps[0])return;if(first==reps[0]){sort(v.begin(),v.end());if(v<r)return;}}
  ++orbits;for(U s:r)out<<s<<' ';out<<'\n';return;}
 int i=low(full^covered);
 for(U s:by[i]){U e=em[s];if(e&covered)continue;if(reps.empty()?minimum[s]!=s:minimum[s]<reps[0])continue;U a=rol(e)|ror(e);bool ok=true;
  for(U r:reps)if((em[r]&a)&&pc(r&s)<2){ok=false;break;}
  if(!ok)continue;reps.push_back(s);if(partial())rec(covered|e);reps.pop_back();
 }
}
int main(int argc,char**argv){d=stoi(argv[1]);if(d<8||d>30)return 1;full=(1u<<d)-1;em.resize(full+1);endpointmask.resize(full+1);by.resize(d);trans.assign(2*d,vector<U>(full+1));
 for(U s=0;s<=full;++s){em[s]=s&rol(s);endpointmask[s]=em[s]|ror(em[s]);if(em[s]&&!(s&rol(s)&rol(rol(s))))for(int i=0;i<d;++i)if(em[s]>>i&1)by[i].push_back(s);
  for(int t=0;t<2*d;++t){U v=0;for(int i=0;i<d;++i)if(s>>i&1)v|=1u<<((t<d?i+t:d-i+t-d)%d);trans[t][s]=v;}
 }
 minimum.resize(full+1,full+1);for(U s=0;s<=full;++s)if(em[s])for(int t=0;t<2*d;++t){U z=trans[t][s];if(em[z]&1)minimum[s]=min(minimum[s],z);}
 out.open(argv[2]);rec(0);cerr<<"D="<<d<<" visits="<<visits<<" labeled viable="<<leaves<<" canonical viable="<<orbits<<"\n";
}
