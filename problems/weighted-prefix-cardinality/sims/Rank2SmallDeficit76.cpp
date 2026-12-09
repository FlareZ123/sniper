#include <algorithm>
#include <array>
#include <bitset>
#include <cassert>
#include <chrono>
#include <functional>
#include <iostream>
#include <map>
#include <set>
#include <string>
#include <vector>
using namespace std;
constexpr size_t MAXW=512, MAXR=2048;
using Mask=bitset<MAXW>;
struct Reach {bitset<MAXR> mask; vector<int> list;};
struct Node {map<int,int> child; bool end=false;};
vector<string> W,R;
vector<vector<int>> tr;
vector<int> full;
vector<Node> trie(1);
vector<Mask> grp,compat;
long long nodes=0, tests=0;
int m,r,nb;
vector<int> C;
int pref(const string&a,const string&b,const map<string,int>&id){
 if(a.size()<=b.size() && b.compare(0,a.size(),a)==0)return id.at(b.substr(a.size()));
 if(b.size()<=a.size() && a.compare(0,b.size(),b)==0)return id.at(a.substr(b.size()));
 return -1;
}
void prep(){
 set<string> ss={""};for(auto&w:W)for(size_t i=0;i<w.size();++i)ss.insert(w.substr(i));
 R.assign(ss.begin(),ss.end());assert(R.size()<MAXR && R[0]=="");map<string,int> id;for(int i=0;i<(int)R.size();++i)id[R[i]]=i;
 full.clear();for(auto&w:W)full.push_back(id.at(w));
 tr.assign(R.size(),vector<int>(W.size()));for(int i=0;i<(int)R.size();++i)for(int j=0;j<(int)W.size();++j)tr[i][j]=pref(R[i],W[j],id);
}
bool addstate(Reach& q,int x){if(x<0)return true;if(x==0)return false;if(!q.mask[x]){q.mask[x]=true;q.list.push_back(x);}return true;}
// Start from exact SP residual closure for previous UD code; insert all new
// prefix-comparison seeds, and all edges labelled by the added codeword from
// the previous residual closure. Newly reached states are closed under every
// codeword, including the new one. No missed epsilon transition is possible.
bool extend(const vector<int>& c,const Reach& old,int w,Reach& out){
 out=old;
 for(int x:c)if(!addstate(out,tr[full[x]][w]))return false;
 size_t oldn=old.list.size();for(size_t i=0;i<oldn;++i)if(!addstate(out,tr[old.list[i]][w]))return false;
 for(size_t i=oldn;i<out.list.size();++i){int x=out.list[i];for(int y:c)if(!addstate(out,tr[x][y]))return false;if(!addstate(out,tr[x][w]))return false;}
 return true;
}
pair<string,int> row(const string&w){size_t i=w.find('b'),j=w.rfind('b');if(i==string::npos)return {"",-1};return {w.substr(i,j-i+1),int(i%r)};}
// Full UD code can be reversed to a row-functional orientation for r=1,2.
bool row_conflict(const string&a,const string&b){auto x=row(a),y=row(b);return x.second>=0 && x==y;}
bool walk(int t,int dep,Mask allowed,const Reach& reach);
bool choose(int k,Mask rem,Mask allowed,int t,int dep,const Reach& reach){
 if(!k)return walk(t,dep+1,allowed,reach);
 while(rem.count()>=(size_t)k){size_t w=rem._Find_first();rem.reset(w);Mask next=allowed&compat[w];if((rem&next).count()<(size_t)(k-1))continue;
  Reach q;++tests;if(!extend(C,reach,w,q))continue;C.push_back(w);if(choose(k-1,rem&next,next,t,dep,q))return true;C.pop_back();}
 return false;
}
bool walk(int t,int dep,Mask allowed,const Reach& reach){
 ++nodes;if(trie[t].end){cerr<<"REALIZED";for(int w:C)cerr<<" "<<W[w];cerr<<"\n";return true;}
 if(trie[t].child.empty())return false;
 assert(dep<(int)grp.size());Mask av=allowed&grp[dep];
 for(auto [k,j]:trie[t].child)if(k<=(int)av.count() && choose(k,av,allowed,j,dep,reach))return true;
 return false;
}
int main(){
 ios::sync_with_stdio(false);cin.tie(nullptr);int N;cin>>m>>r>>N;int S=0;
 for(int t=0;t<N;++t){int s;cin>>s;S=max(S,s);int u=0;for(int i=0;i<2*s;++i){int k;cin>>k;auto it=trie[u].child.find(k);if(it==trie[u].child.end()){int v=trie.size();trie[u].child[k]=v;trie.emplace_back();u=v;}else u=it->second;}trie[u].end=true;}
 W.push_back(string(r,'a'));if(m)W.push_back(string(m,'b'));nb=W.size();
 vector<int> group={-1};if(m)group.push_back(-1);
 for(int s=1;s<=S;++s)for(int a=1;a<=2;++a){int n=s+a;for(int i=0;i<n;++i){if(a==1){string w(n,'b');w[i]='a';W.push_back(w);group.push_back(2*(s-1));}else for(int j=i+1;j<n;++j){string w(n,'b');w[i]=w[j]='a';W.push_back(w);group.push_back(2*(s-1)+1);}}}
 assert(W.size()<MAXW);prep();Reach base;C.clear();for(int j=0;j<nb;++j){Reach out;assert(extend(C,base,j,out));base=out;C.push_back(j);}
 Mask allowed;grp.resize(2*S);compat.resize(W.size());
 for(int j=nb;j<(int)W.size();++j){Reach out;if(!extend(C,base,j,out))continue;if(m){auto [s,p]=row(W[j]);if(p==0 && s.find('a')==string::npos && s.size()%m==0)continue;}allowed.set(j);grp[group[j]].set(j);compat[j]=Mask().set();compat[j].reset(j);}
 // Pairwise compatibility is a necessary filter only; actual full SP closure
 // is checked at every extension. Row condition preserves one orientation.
 for(size_t i=allowed._Find_first();i<W.size();i=allowed._Find_next(i)){
  Reach ri;assert(extend(C,base,i,ri));C.push_back(i);
  for(size_t j=allowed._Find_next(i);j<W.size();j=allowed._Find_next(j)){Reach rj;if(row_conflict(W[i],W[j])||!extend(C,ri,j,rj)){compat[i].reset(j);compat[j].reset(i);}}
  C.pop_back();
 }
 auto start=chrono::steady_clock::now();bool bad=walk(0,0,allowed,base);
 cout<<"m="<<m<<" r="<<r<<" profiles="<<N<<" words="<<allowed.count()<<" nodes="<<nodes<<" tests="<<tests<<" result="<<(bad?"FAIL":"PASS")<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";
 return bad?1:0;
}
