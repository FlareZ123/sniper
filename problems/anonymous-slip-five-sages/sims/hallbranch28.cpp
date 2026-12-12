// Exact conditional Hall-support propagation for five-sage anchors.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <map>
#include <set>
#include <string>
#include <vector>
using namespace std;
using U=uint32_t;
using View=array<int,3>;
struct Entry { U poss=0; U support[5][3]{}; };
vector<Entry> tab[6]; int pow7[6]={1,7,49,343,2401,16807};
vector<array<int,3>> hist[6]; int hi[6][6][6];
vector<array<int,5>> seats;
vector<int> stars[100]; int pos[100][6];
vector<pair<vector<int>,vector<int>>> pairs;
vector<int> interiors;
int marks[2];
int pc(U x){return __builtin_popcount(x);}
int bit(U x){return __builtin_ctz(x);}
void prep(){
 for(int n=0;n<=5;n++){
  for(int a=0;a<=n;a++)for(int b=0;b<=n-a;b++){
   hi[n][a][b]=hist[n].size();hist[n].push_back({a,b,n-a-b});
  }
  tab[n].resize(pow7[n]); int lim=1;for(int j=0;j<n;j++)lim*=3;
  for(int k=0;k<pow7[n];k++){
   int d[5],r=k;for(int j=0;j<n;j++){d[j]=r%7+1;r/=7;}
   for(int w=0;w<lim;w++){
    int c[5],ct[3]={},x=w;bool ok=1;
    for(int j=0;j<n;j++){c[j]=x%3;x/=3;ok&=(d[j]>>c[j])&1;ct[c[j]]++;}
    if(!ok)continue;U h=1u<<hi[n][ct[0]][ct[1]];
    tab[n][k].poss|=h;for(int j=0;j<n;j++)tab[n][k].support[j][c[j]]|=h;
   }
  }
 }
 array<int,5> p={0,1,2,3,4};vector<array<View,5>> raw;set<View> vs;
 do {array<View,5> a;for(int j=0;j<5;j++){a[j]={j?p[j-1]:-1,p[j],j<4?p[j+1]:-1};vs.insert(a[j]);}raw.push_back(a);}while(next_permutation(p.begin(),p.end()));
 assert(vs.size()==100);map<View,int> ids;int i=0;for(auto v:vs)ids[v]=i++;
 int mi=0,jj=0;for(auto v:vs)if(v[0]>=0&&v[2]>=0){interiors.push_back(ids[v]);if(jj==3||jj==12)marks[mi++]=ids[v];jj++;}
 assert(mi==2&&interiors.size()==60);
 for(auto a:raw){array<int,5>s;int k=seats.size();for(int j=0;j<5;j++){int v=ids[a[j]];pos[v][stars[v].size()]=j;stars[v].push_back(k);s[j]=v;}seats.push_back(s);}
 for(int s=0;s<120;s++)for(int t=s+1;t<120;t++){
  vector<int>l,r;for(int v:seats[s])if(find(seats[t].begin(),seats[t].end(),v)==seats[t].end())l.push_back(v);
  if(l.size()==5)continue;for(int v:seats[t])if(find(seats[s].begin(),seats[s].end(),v)==seats[s].end())r.push_back(v);assert(l.size()==r.size());pairs.push_back({l,r});
 }
 assert(seats.size()==120&&pairs.size()==1260);for(auto& s:stars)assert(s.size()==6);
}
struct State{
 U D[100],H[120]; bool changed=false;int reason=0;
 bool set(U &x,U y){U z=x&y;if(z!=x){x=z;changed=true;}return z!=0;}
 template<class A> int key(const A& s){int k=0,j=0;for(int v:s){assert(D[v]);k+=(D[v]-1)*pow7[j++];}return k;}
 template<class A> bool colors(const A& s,const Entry&e,U h){int j=0;for(int v:s){U d=0;for(int c=0;c<3;c++)if(e.support[j][c]&h)d|=1u<<c;if(!set(D[v],d))return false;j++;}return true;}
 bool seat(int s){auto&a=seats[s];auto&e=tab[5][key(a)];if(!set(H[s],e.poss))return false;return colors(a,e,H[s]);}
 // Hall's theorem and its forced-edge corollary: every tight subset
 // excludes all its labels from variables outside the subset.
 bool match(U a[6]){U u[64]={},ban[6]={};for(int m=1;m<64;m++){
   int k=bit(m);u[m]=u[m&(m-1)]|a[k];int p=pc(u[m]),q=pc(m);if(p<q)return false;
   if(p==q)for(int j=0;j<6;j++)if(!(m>>j&1))ban[j]|=u[m];
  }for(int j=0;j<6;j++){a[j]&=~ban[j];assert(a[j]);}return true;
 }
 bool star(int v){
  U vs=0,hs[6]={},cs[6][5]={};auto &st=stars[v];int ks[6];for(int i=0;i<6;i++)ks[i]=key(seats[st[i]]);
  for(int c=0;c<3;c++)if(D[v]>>c&1){
   U a[6];const Entry* e[6];bool ok=true;
   for(int i=0;i<6;i++){int j=pos[v][i];e[i]=&tab[5][ks[i]+((1<<c)-int(D[v]))*pow7[j]];a[i]=e[i]->poss&H[st[i]];ok&=a[i]!=0;}
   if(!ok||!match(a))continue;
   vs|=1u<<c;for(int i=0;i<6;i++){hs[i]|=a[i];for(int j=0;j<5;j++)for(int k=0;k<3;k++)if(e[i]->support[j][k]&a[i])cs[i][j]|=1u<<k;}
  }
  if(!set(D[v],vs))return false;
  for(int i=0;i<6;i++){int s=st[i];if(!set(H[s],hs[i]))return false;for(int j=0;j<5;j++)if(!set(D[seats[s][j]],cs[i][j]))return false;}
  return true;
 }
 bool pairconstraint(const vector<int>&l,const vector<int>&r){int n=l.size();const Entry &a=tab[n][key(l)],&b=tab[n][key(r)];U x=a.poss,y=b.poss;if(pc(x)==1)y&=~x;if(pc(b.poss)==1)x&=~b.poss;if(!x||!y)return false;return colors(l,a,x)&&colors(r,b,y);}
 bool unmarked(int v){if(v==marks[0]||v==marks[1])return true;U common=0;for(int s:stars[v]){array<int,2>a={seats[s][0],seats[s][4]};U h=tab[2][key(a)].poss;if(pc(h)!=1)return true;if(common&&h!=common)return true;common=h;}return false;}
 void init(const string&w){for(int v=0;v<100;v++)D[v]=w[v]=='-'?7u:1u<<(w[v]-'0');for(U&h:H)h=(1u<<21)-1;}
 bool propagate(int mode){
  do{changed=false;for(int s=0;s<120;s++)if(!seat(s)){reason=1;return false;}
   for(int v=0;v<100;v++)if(!star(v)){reason=2;return false;}
   if(mode>=1){for(auto&p:pairs)if(!pairconstraint(p.first,p.second)){reason=3;return false;}
    for(int v:interiors)if(!unmarked(v)){reason=4;return false;}}
  }while(changed);return true;
 }
};
// Return 0 if all branches contradict, 1 if unresolved or full candidate.
int dfs(State s,int mode,int& nodes,int budget){
 if(nodes>=budget)return 1;++nodes;
 if(!s.propagate(mode))return 0;
 int best=99,score=-1,which=-1;bool ish=false;
 for(int v=0;v<100;v++){int n=pc(s.D[v]);if(n<2)continue;int q=0;
  for(int t:stars[v]){q+=21-pc(s.H[t]);for(int u:seats[t])if(u!=v)q+=3-pc(s.D[u]);}
  if(n<best||(n==best&&q>score)){best=n;score=q;which=v;ish=false;}
 }
 for(int t=0;t<120;t++){int n=pc(s.H[t]);if(n<2||n>best)continue;int q=0;for(int u:seats[t])q+=6*(3-pc(s.D[u]));
  if(n<best||(n==best&&q>score)){best=n;score=q;which=t;ish=true;}
 }
 if(which<0)return 1;
 U a=ish?s.H[which]:s.D[which];
 while(a){U x=a&-a;a-=x;State child=s;if(ish)child.H[which]=x;else child.D[which]=x;if(dfs(child,mode,nodes,budget))return 1;}
 return 0;
}
int main(int argc,char**argv){assert(argc>=3);prep();ifstream f(argv[1]);ofstream o(argv[2]);int mode=argc>3?stoi(argv[3]):1;int cap=argc>4?stoi(argv[4]):1000000000;vector<int> ids;vector<string> words;int id;string w;while(f>>id>>w){assert(w.size()==100);ids.push_back(id);words.push_back(w);if(int(ids.size())==cap)break;}
 int budget=argc>5?stoi(argv[5]):100; vector<int> status(ids.size()), counts(ids.size());
 #pragma omp parallel for schedule(dynamic,32)
 for(int i=0;i<(int)ids.size();i++){State s;s.init(words[i]); if(!s.propagate(mode))status[i]=s.reason;else{int n=0;status[i]=dfs(s,mode,n,budget)?0:5;counts[i]=n;}}
 int count[6]={};long long sum=0;for(int i=0;i<(int)ids.size();i++){count[status[i]]++;sum+=counts[i];o<<ids[i]<<' '<<status[i]<<' '<<counts[i]<<'\n';}for(int j=0;j<6;j++)cout<<j<<' '<<count[j]<<'\n';cout<<"nodes "<<sum<<'\n';
}
