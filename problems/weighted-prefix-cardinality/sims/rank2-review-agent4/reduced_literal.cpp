// Exact independent exceptional-window UD enumeration. No floating point.
#include <algorithm>
#include <bitset>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <string>
#include <vector>
using namespace std;
constexpr size_t WMAX=512,RMAX=2048;
using Mask=bitset<WMAX>;
struct Reach{bitset<RMAX> seen; vector<int> queue;};
struct Trie{map<int,int> child;bool end=false;};
vector<string> words,resids;
vector<vector<int>> edge;
vector<int> full,chosen;
vector<Mask> group,allowedAfter;
vector<Trie> trie(1);
int e,S,m,r;uint64_t nodes=0,tests=0;
int compare(const string&a,const string&b,const map<string,int>&ids){
 if(a.size()<=b.size()&&b.compare(0,a.size(),a)==0)return ids.at(b.substr(a.size()));
 if(b.size()<=a.size()&&a.compare(0,b.size(),b)==0)return ids.at(a.substr(b.size()));return -1;
}
bool add(Reach&q,int a){if(a<0)return true;if(a==0)return false;if(!q.seen[a]){q.seen.set(a);q.queue.push_back(a);}return true;}
bool extend(const Reach&old,int w,Reach&now){
 now=old;for(int v:chosen)if(!add(now,edge[full[v]][w]))return false;
 for(int v:old.queue)if(!add(now,edge[v][w]))return false;
 for(size_t j=old.queue.size();j<now.queue.size();++j){int v=now.queue[j];if(!add(now,edge[v][w]))return false;for(int z:chosen)if(!add(now,edge[v][z]))return false;}return true;
}
pair<string,int> row(const string&w){auto a=w.find('b'),b=w.rfind('b');if(a==string::npos)return {"",-1};return {w.substr(a,b-a+1),int(a%r)};}
bool walk(int t,int g,Mask avail,const Reach&q);
bool select(int t,int g,int k,Mask pool,Mask avail,const Reach&q){
 if(k==0)return walk(t,g+1,avail,q);
 while(pool.count()>=size_t(k)){int w=pool._Find_first();pool.reset(w);Mask next=avail&allowedAfter[w];if((pool&next).count()<size_t(k-1))continue;
  Reach child;++tests;if(!extend(q,w,child))continue;chosen.push_back(w);if(select(t,g,k-1,pool&next,next,child))return true;chosen.pop_back();}return false;
}
bool walk(int t,int g,Mask avail,const Reach&q){
 ++nodes;if(trie[t].end){cerr<<"UD BAD PROFILE:";for(int w:chosen)cerr<<" "<<words[w];cerr<<"\n";return true;}
 if(trie[t].child.empty())return false;assert(g<(int)group.size());Mask pool=avail&group[g];
 for(auto[k,j]:trie[t].child)if(k<=(int)pool.count()&&select(j,g,k,pool,avail,q))return true;return false;
}
int main(){
 int N;cin>>e>>S>>m>>r>>N;assert(e>=1&&S>=2*e&&S<=8&&m>=0&&m<=S&&(r==1||r==2));
 for(int i=0;i<N;++i){int u=0;for(int g=0;g<2*S;++g){int k;cin>>k;assert(k>=0);auto it=trie[u].child.find(k);if(it==trie[u].child.end()){int v=trie.size();trie[u].child[k]=v;trie.emplace_back();u=v;}else u=it->second;}trie[u].end=true;}
 words.push_back(string(r,'a'));if(m)words.push_back(string(m,'b'));int fixed=words.size();vector<int>groups(fixed,-1);
 for(int s=1;s<=S;++s)for(int a=1;a<=2;++a){int n=s+a;for(int i=0;i<n;++i){string w(n,'b');w[i]='a';if(a==1){words.push_back(w);groups.push_back(2*(s-1));}else for(int j=i+1;j<n;++j){w[j]='a';words.push_back(w);groups.push_back(2*(s-1)+1);w[j]='b';}}}
 assert(words.size()<WMAX);set<string>rs={""};for(auto&w:words)for(size_t i=0;i<w.size();++i)rs.insert(w.substr(i));resids.assign(rs.begin(),rs.end());assert(resids.size()<RMAX&&resids[0].empty());map<string,int>ids;for(int j=0;j<(int)resids.size();++j)ids[resids[j]]=j;
 for(auto&w:words)full.push_back(ids.at(w));edge.resize(resids.size());for(int i=0;i<(int)resids.size();++i){edge[i].resize(words.size());for(int j=0;j<(int)words.size();++j)edge[i][j]=compare(resids[i],words[j],ids);}
 Reach base;for(int w=0;w<fixed;++w){Reach q;assert(extend(base,w,q));base=q;chosen.push_back(w);}
 group.resize(2*S);allowedAfter.resize(words.size());Mask avail;
 for(int w=fixed;w<(int)words.size();++w){Reach q;if(!extend(base,w,q))continue;auto[core,phase]=row(words[w]);if(m&&phase==0&&core.find('a')==string::npos&&core.size()%m==0)continue;avail.set(w);group[groups[w]].set(w);allowedAfter[w].set();allowedAfter[w].reset(w);}
 for(size_t i=avail._Find_first();i<words.size();i=avail._Find_next(i)){Reach q;assert(extend(base,i,q));chosen.push_back(i);for(size_t j=avail._Find_next(i);j<words.size();j=avail._Find_next(j)){Reach qq;if(row(words[i])==row(words[j])||!extend(q,j,qq)){allowedAfter[i].reset(j);allowedAfter[j].reset(i);}}chosen.pop_back();}
 bool bad=walk(0,0,avail,base);cout<<"e="<<e<<" S="<<S<<" m="<<m<<" r="<<r<<" profiles="<<N<<" nodes="<<nodes<<" tests="<<tests<<" result="<<(bad?"FAIL":"PASS")<<"\n";return bad?1:0;
}
