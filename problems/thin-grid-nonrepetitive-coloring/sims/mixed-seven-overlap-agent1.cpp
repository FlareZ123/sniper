// Exact recurrent-window reduction for the two remaining seven-mixed masks.
#define main prior_four_mixed_replay
#include "mixed-template-grammar-agent1.cpp"
#undef main
#include <functional>
#include <unordered_set>
#include <queue>
using namespace std;
using MaskAut=vector<array<int,5>>;
MaskAut autos(const string&m){MaskAut A;for(auto&p:P)if(applymask(m,p)==m)A.push_back(p);return A;}
vector<string> exact_words(string m,int width){
 auto A=autos(m);vector<string> cols;
 for(int a=0;a<5;a++)for(int b=0;b<5;b++)for(int c=0;c<5;c++)
  if(allowed(m,a,b,1)&&allowed(m,b,c,1))cols.push_back(string{char('0'+a),char('0'+b),char('0'+c)});
 unordered_set<string> cur={""};
 for(int k=1;k<=width;k++){
  unordered_set<string> next,seen;
  for(const auto&s:cur)for(const auto&c:cols){
   bool ok=true;if(!s.empty())for(int r=0;r<3;r++)if(!allowed(m,s[s.size()-3+r]-'0',c[r]-'0',2))ok=false;
   if(!ok)continue;string t=s+c;
   if(k>1&&!cur.count(normword(t.substr(3),A)))continue;
   string z=normword(t,A);if(!seen.insert(z).second)continue;
   if(!Check(t).bad(s.size()))next.insert(z);
  }
  cur=move(next);cerr<<m<<" width "<<k<<" words "<<cur.size()<<"\n";
 }
 return {cur.begin(),cur.end()};
}
struct Edge{int u,v;string w;};
struct Recurrence{int nodes,edges,components,core_nodes,core_edges,longest,before,after,acyclic;vector<string> words;};
Recurrence overlap(const string&m,const vector<string>&W){
 auto A=autos(m);map<string,int> ids;vector<Edge>E;vector<vector<int>>G,R;
 auto index=[&](string s){s=normword(s,A);auto p=ids.emplace(s,ids.size());if(p.second){G.emplace_back();R.emplace_back();}return p.first->second;};
 for(const auto&w:W){int u=index(w.substr(0,w.size()-3)),v=index(w.substr(3));E.push_back({u,v,w});G[u].push_back(v);R[v].push_back(u);}
 int n=G.size();vector<int>seen(n),order,comp(n,-1),sizes;
 function<void(int)> dfs=[&](int v){seen[v]=1;for(int u:G[v])if(!seen[u])dfs(u);order.push_back(v);};
 for(int v=0;v<n;v++)if(!seen[v])dfs(v);
 function<void(int,int)> rev=[&](int v,int c){comp[v]=c;sizes[c]++;for(int u:R[v])if(comp[u]<0)rev(u,c);};
 for(auto it=order.rbegin();it!=order.rend();++it)if(comp[*it]<0){sizes.push_back(0);rev(*it,sizes.size()-1);}
 int C=sizes.size(),core=-1;vector<set<int>>dag(C);vector<int>cyclic(C),in(C),pre(C),post(C),avoid(C,-1000000000),topo;
 for(int i=0;i<C;i++)if(sizes[i]>1)cyclic[i]=1;
 for(auto&e:E){int a=comp[e.u],b=comp[e.v];if(a==b)cyclic[a]=1;else if(dag[a].insert(b).second)in[b]++;}
 for(int c=0;c<C;c++)if(cyclic[c]){assert(core<0);core=c;}assert(core>=0);
 queue<int>Q;for(int i=0;i<C;i++){if(!in[i])Q.push(i);if(i!=core)avoid[i]=0;}
 while(!Q.empty()){int c=Q.front();Q.pop();topo.push_back(c);for(int d:dag[c]){pre[d]=max(pre[d],pre[c]+1);if(c!=core&&d!=core)avoid[d]=max(avoid[d],avoid[c]+1);if(--in[d]==0)Q.push(d);}}
 assert((int)topo.size()==C);for(auto it=topo.rbegin();it!=topo.rend();++it)for(int d:dag[*it])post[*it]=max(post[*it],post[d]+1);
 vector<string> recurrent;for(auto&e:E)if(comp[e.u]==core&&comp[e.v]==core)recurrent.push_back(e.w);
 return {n,(int)E.size(),C,sizes[core],(int)recurrent.size(),*max_element(pre.begin(),pre.end()),pre[core],post[core],*max_element(avoid.begin(),avoid.end()),recurrent};
}
bool fits(string m,const string&w){for(int i=0;i<(int)w.size();i+=3){for(int r=0;r<2;r++)if(!allowed(m,w[i+r]-'0',w[i+r+1]-'0',1))return false;if(i+3<(int)w.size())for(int r=0;r<3;r++)if(!allowed(m,w[i+r]-'0',w[i+3+r]-'0',2))return false;}return true;}
char other(char x){assert(x=='3'||x=='4');return '7'-x+'0';}
char flip(char x,char a){if(a=='0')return '1';if(a=='1')return '0';if(a=='2')return other(x);assert(a==other(x));return '2';}
string AA(char x,char a){return string{x,a,x};}
string NN(char x,char a){return string{flip(x,a),a,flip(x,a)};}
string switched_motif(char x,char a,char b,int type,int side){
 string s=AA(x,a)+string{flip(x,a),x,flip(x,b)}+AA(x,b)+NN(x,flip(x,a))+NN(x,b);
 if(type==0)s+=NN(x,a);else{s+=string{x,a,flip(x,a)}+NN(x,b);if(type==1)s+=NN(x,flip(x,a));else{assert(type==2&&a=='2');s+=string{'2',x,'2'};}}
 if(side)for(int i=0;i<(int)s.size();i+=3)swap(s[i],s[i+2]);return s;
}
void switched_grammar(const string&w){
 int n=w.size()/3;vector<int>pos;
 for(int i=0;i+2<n;i++){char x=w[3*i],a=w[3*i+1],b=w[3*i+7];if((x=='3'||x=='4')&&w.substr(3*i,3)==AA(x,a)&&w.substr(3*i+6,3)==AA(x,b)&&w[3*i+4]==x&&((a<'2')!=(b<'2')))pos.push_back(i);}
 assert(pos.size()>=2&&pos.front()<=7&&n-1-pos.back()<=9);
 vector<array<int,2>> modes;
 for(int k=0;k+1<(int)pos.size();k++){
  int i=pos[k],j=pos[k+1],d=j-i;char x=w[3*i],a=w[3*i+1],b=w[3*i+7],y=w[3*j];assert(d==6||d==8);int type=d==6?0:x==y?1:2;
  assert(y==(type==2?other(x):x));assert(type!=2||a=='2');assert(w[3*j+1]==b&&w[3*j+7]==(type==0?flip(x,a):a));
  int side=-1;for(int s=0;s<2;s++)if(w.substr(3*i,3*d)==switched_motif(x,a,b,type,s)){assert(side<0);side=s;}assert(side>=0);modes.push_back({type,side});
 }
 for(int i=0;i+1<(int)modes.size();i++){auto[t,s]=modes[i];if(t)assert(modes[i+1][1]==(s^(t==1)));}
}
int main(int argc,char**argv){init();for(string m:{"1233323333","1233233333"}){
 if(argc>1&&m!=argv[1])continue;
 vector<string> W;
 if(argc>2){ifstream f(argv[2]);string w;while(f>>w)W.push_back(w);}else W=exact_words(m,20);
 auto r=overlap(m,W);cout<<m<<" "<<r.nodes<<" "<<r.edges<<" "<<r.components<<" "<<r.core_nodes<<" "<<r.core_edges<<" "<<r.longest<<" "<<r.before<<" "<<r.after<<" "<<r.acyclic<<"\n";
 if(m=="1233323333"){
  assert(r.nodes==8709&&r.edges==12602&&r.components==8298&&r.core_nodes==412&&r.core_edges==480&&r.longest==44&&r.before==22&&r.after==22&&r.acyclic==26);
  string star="1223223133";assert(normmask(star)=="1223223133");for(auto&p:autos(m))assert(applymask(star,p)==star);for(auto&w:r.words)assert(fits(star,w));
 }else{
  assert(r.nodes==11228&&r.edges==16444&&r.components==10745&&r.core_nodes==484&&r.core_edges==572&&r.longest==34&&r.before==17&&r.after==17&&r.acyclic==25);
  for(auto&w:r.words)switched_grammar(w);
 }
 cout<<"PASS "<<m<<" recurrent-window theorem\n";
}}
