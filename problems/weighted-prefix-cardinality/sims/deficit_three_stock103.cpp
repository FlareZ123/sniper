#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <map>
#include <numeric>
#include <string>
#include <vector>
using namespace std;
constexpr int BMAX=10,AMAX=3;
struct Word{string s; int a,b,l,r,core;};
vector<Word> words;map<string,int> id;vector<vector<int>> tr;int empty_id;
struct State{vector<int> selected,reach;};
int findid(string const&s){auto it=id.find(s);assert(it!=id.end());return it->second;}
int cmp(string const&a,string const&b){if(a.size()<=b.size()&&b.compare(0,a.size(),a)==0)return findid(b.substr(a.size()));if(b.size()<=a.size()&&a.compare(0,b.size(),b)==0)return findid(a.substr(b.size()));return -1;}
bool add(State const&st,int w,State&out){
    out=st;vector<unsigned char> seen(words.size());for(int u:st.reach)seen[u]=1;
    auto push=[&](int v){if(v<0)return true;if(v==empty_id)return false;if(!seen[v]){seen[v]=1;out.reach.push_back(v);}return true;};
    for(int u:st.selected)if(!push(tr[u][w]))return false;
    for(int u:st.reach)if(!push(tr[u][w]))return false;
    out.selected.push_back(w);
    for(size_t p=st.reach.size();p<out.reach.size();++p)for(int v:out.selected)if(!push(tr[out.reach[p]][v]))return false;
    return true;
}
void generate(string s,int a,int b){id[s]=words.size();int l=s.find('b'),r=s.rfind('b');words.push_back({s,a,b,l<0?a:l,r<0?a:(int)s.size()-r-1,-1});if(a<AMAX)generate(s+"a",a+1,b);if(b<BMAX)generate(s+"b",a,b+1);}

struct Candidate{int w,weight,core,b;State state;};
vector<Candidate> C;vector<vector<signed char>> edge;long long calls,pairs;vector<int>witness;
int pow3(int k){int x=1;while(k-->0)x*=3;return x;}
int g(int r,int k){if(k<0)return 0;if(r==0)return pow3(k);return g(r,k-1)+g(r-1,k);}
int coeff(int a,int j,int k){return a<j?g(j-a,k):(1<<(a-j))*g(0,k-(a-j));}
int group_bound(vector<int>const&v,int budget){vector<int>best(words.size());int sum=0;for(int u:v){auto const&c=C[u];int x=max(0,c.weight-best[c.core]);best[c.core]+=x;if(c.b!=3)sum+=x;}vector<int> b;for(int u=0;u<(int)words.size();++u)if(words[u].b==3&&best[u])b.push_back(best[u]);sort(b.rbegin(),b.rend());for(int i=0;i<budget&&i<(int)b.size();++i)sum+=b[i];return sum;}
bool compatible(int u,int v){if(u==v||C[u].core==C[v].core)return false;if(edge[u][v]<0){++pairs;State st;edge[u][v]=edge[v][u]=add(C[u].state,C[v].w,st)?1:0;}return edge[u][v]!=0;}
int color_bound(vector<int>const&v,int budget){vector<vector<int>> colors;vector<int> maxw;for(int u:v){size_t k=0;for(;k<colors.size();++k){bool ok=true;for(int w:colors[k])if(compatible(u,w)){ok=false;break;}if(ok)break;}if(k==colors.size()){colors.push_back({});maxw.push_back(0);}colors[k].push_back(u);maxw[k]=max(maxw[k],C[u].weight);}return accumulate(maxw.begin(),maxw.end(),0);}
bool search(State const&st,vector<int> v,int target,int budget){++calls;if(target<=0){witness=st.selected;return true;}if(v.empty()||group_bound(v,budget)<target||color_bound(v,budget)<target)return false;
 while(!v.empty()){if(group_bound(v,budget)<target||color_bound(v,budget)<target)return false;int u=v.front();v.erase(v.begin());int b=budget-(C[u].b==3);if(b<0)continue;State next;if(!add(st,C[u].w,next))continue;vector<int>vv;for(int w:v)if((b>0||C[w].b!=3)&&compatible(u,w))vv.push_back(w);if(search(next,move(vv),target-C[u].weight,b))return true;}
 return false;
}
int main(int argc,char**argv){generate("",0,0);empty_id=findid("");for(auto&w:words)if(w.b)w.core=findid(w.s.substr(w.l,w.s.size()-w.l-w.r));tr.assign(words.size(),vector<int>(words.size()));for(int u=0;u<(int)words.size();++u)for(int v=0;v<(int)words.size();++v)tr[u][v]=cmp(words[u].s,words[v].s);
 int S,j,target,budget,n,shift;long long tested=0;while(cin>>S>>j>>target>>budget>>shift>>n){State base,tmp;for(int i=0;i<n;++i){string s;cin>>s;bool ok=add(base,findid(s),tmp);assert(ok);base=move(tmp);}C.clear();witness.clear();calls=pairs=0;
 if(target<=0)witness=base.selected;else{for(int u=0;u<(int)words.size();++u){auto const&w=words[u];if(w.b<3||w.b>S||(budget==0&&w.b==3))continue;int weight=coeff(w.a,j,S-w.b)-(w.b==3?shift:0);if(weight<=0)continue;State st;if(add(base,u,st))C.push_back({u,weight,w.core,w.b,move(st)});}sort(C.begin(),C.end(),[](auto const&a,auto const&b){if(a.weight!=b.weight)return a.weight>b.weight;return a.w<b.w;});vector<int>v(C.size());iota(v.begin(),v.end(),0);if(group_bound(v,budget)>=target){edge.assign(C.size(),vector<signed char>(C.size(),-1));search(base,v,target,budget);}}
 ++tested;if(witness.empty())cout<<"PASS "<<tested<<" "<<C.size()<<" "<<pairs<<" "<<calls<<endl;else{cout<<"WIT "<<tested;for(int u:witness)cout<<" "<<words[u].s;cout<<endl;}
 }
}
