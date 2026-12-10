// Independent finite checker for a factor-closed equality-pattern invariant.
// A pattern is forbidden whenever all its specified equalities hold.
// Uses literal words, not union-find witness search.
#include <algorithm>
#include <cassert>
#include <cstring>
#include <functional>
#include <iostream>
#include <set>
#include <string>
#include <unordered_set>
#include <utility>
#include <vector>
using namespace std;
struct Pat {int n; vector<pair<int,int>> eq;};
int Q,P;vector<Pat> extra;vector<string> names;
string canon(string w){int tab[256];fill(tab,tab+256,-1);int c=0;for(char& a:w){auto z=(unsigned char)a;if(tab[z]<0)tab[z]=c++;a=char(tab[z]);}return w;}
bool good(const string&w){int n=w.size();for(int k=1;k<=P&&2*k<=n;k++)for(int s=0;s+2*k<=n;s++)if(memcmp(w.data()+s,w.data()+s+k,k)==0)return false;for(auto&f:extra)for(int s=0;s+f.n<=n;s++){bool bad=true;for(auto [i,j]:f.eq)if(w[s+i]!=w[s+j]){bad=false;break;}if(bad)return false;}return true;}
void rgs(int n,const function<void(const string&)>&emit,string&w,int d){if(n==0){emit(w);return;}for(int c=0;c<min(Q,d+1);c++){w+=char(c);rgs(n-1,emit,w,max(d,c+1));w.pop_back();}}
void allRGS(int n,const function<void(const string&)>&emit){string w;rgs(n,emit,w,0);}
using Near=pair<string,int>;
int main(int argc,char**argv){assert(argc>=3);Q=stoi(argv[1]);P=stoi(argv[2]);assert(2<=Q&&Q<=12&&P>=1);for(int i=3;i<argc;i++){string s=canon(argv[i]);Pat f{int(s.size()),{}};int first[256];fill(first,first+256,-1);for(int j=0;j<int(s.size());j++){int a=(unsigned char)s[j];if(first[a]>=0)f.eq.emplace_back(first[a],j);else first[a]=j;}assert(!f.eq.empty());extra.push_back(move(f));names.push_back(move(s));}assert(good("")&&good(string(1,0)));
set<string> forbidden;long long squares=0,realizations=0;for(int k=1;k<=P;k++)allRGS(k,[&](const string&t){squares++;forbidden.insert(t+t);});for(auto&s:names){int d=*max_element(s.begin(),s.end())+1;allRGS(d,[&](const string&t){string v;for(int c:s)v+=t[c];realizations++;forbidden.insert(v);});}
set<Near> ns;for(auto&f:forbidden)for(int i=0;i<int(f.size());i++){string u=canon(f.substr(0,i)+f.substr(i+1));if(good(u))ns.emplace(move(u),i);}cerr<<"canonical square halves "<<squares<<" extra coarsenings "<<realizations<<" distinct forbidden words "<<forbidden.size()<<" near "<<ns.size()<<endl;
vector<Near>N(ns.begin(),ns.end());unordered_set<string>seen;long long compatible=0,raw=0,admissible=0,dead=0;
for(auto&[a,i]:N)for(auto&[b,j]:N){if(i<j||int(a.size())-i>int(b.size())-j)continue;int n=int(a.size())-i+j;int m[12],rev[12];fill(m,m+12,-1);fill(rev,rev+12,-1);bool ok=true;for(int k=0;k<n;k++){int x=b[k],y=a[i-j+k];if((m[x]>=0&&m[x]!=y)||(rev[y]>=0&&rev[y]!=x)){ok=false;break;}m[x]=y;rev[y]=x;}if(!ok)continue;compatible++;int d=*max_element(b.begin(),b.end())+1;
 function<void(int)>rec=[&](int k){if(k<d){if(m[k]>=0){rec(k+1);return;}for(int c=0;c<Q;c++)if(rev[c]<0){m[k]=c;rev[c]=k;rec(k+1);rev[c]=-1;m[k]=-1;}return;}string u=a;for(int z=n;z<int(b.size());z++)u+=char(m[int(b[z])]);u=canon(move(u));raw++;string key=u+char(i);if(!seen.insert(move(key)).second)return;if(!good(u))return;admissible++;for(int c=0;c<Q;c++)if(good(u.substr(0,i)+char(c)+u.substr(i)))return;dead++;if(dead<=10){cerr<<"DEAD ";for(int z=0;z<int(u.size());z++){if(z==i)cerr<<'|';cerr<<char('a'+u[z]);}if(i==int(u.size()))cerr<<'|';cerr<<endl;}};rec(0);
}
cout<<"Q "<<Q<<" P "<<P<<" pairs "<<compatible<<" assignments "<<raw<<" unions "<<seen.size()<<" admissible "<<admissible<<" dead "<<dead<<endl;return dead?1:0;}
