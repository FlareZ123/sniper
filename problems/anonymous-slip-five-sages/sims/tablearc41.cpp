// Literal seat-pattern AC, conditional Hall, and endpoint-diversity CSP.
// Zero result only on a proved empty domain or complete contradictory branching.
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
using U=uint32_t;using L=uint64_t;using View=array<int,3>;
struct B{
 L w[4]{}; bool any()const{return w[0]|w[1]|w[2]|w[3];}
 bool operator==(const B&b)const{return w[0]==b.w[0]&&w[1]==b.w[1]&&w[2]==b.w[2]&&w[3]==b.w[3];}
 B operator&(const B&b)const{B c;for(int i=0;i<4;i++)c.w[i]=w[i]&b.w[i];return c;}
 B operator|(const B&b)const{B c;for(int i=0;i<4;i++)c.w[i]=w[i]|b.w[i];return c;}
 B operator-(const B&b)const{B c;for(int i=0;i<4;i++)c.w[i]=w[i]&~b.w[i];return c;}
 B& operator|=(const B&b){for(int i=0;i<4;i++)w[i]|=b.w[i];return *this;}
 void add(int p){w[p/64]|=1ull<<(p%64);}
 int first()const{for(int i=0;i<4;i++)if(w[i])return i*64+__builtin_ctzll(w[i]);return -1;}
 int count()const{int n=0;for(auto x:w)n+=__builtin_popcountll(x);return n;}
};
int pc(U x){return __builtin_popcount(x);}int bit(U x){return __builtin_ctz(x);}
B all,cm[5][3],hm[21],em[6];int pat[243][5],ph[243],pe[243];
vector<array<int,5>> seats;vector<int> stars[100];int pos[100][6];bool interior[100],marked[100];
struct Edge{int dst;vector<B> from,to;};vector<Edge> edges[120];
void prep(uint64_t mask){
 int hi[6][6]={},ei[3][3]={},h=0,e=0;for(int a=0;a<=5;a++)for(int b=0;b<=5-a;b++)hi[a][b]=h++;
 for(int a=0;a<=2;a++)for(int b=0;b<=2-a;b++)ei[a][b]=e++;
 for(int p=0;p<243;p++){int x=p,n[3]={},m[3]={};all.add(p);for(int j=0;j<5;j++){int c=x%3;x/=3;pat[p][j]=c;cm[j][c].add(p);n[c]++;if(j==0||j==4)m[c]++;}ph[p]=hi[n[0]][n[1]];pe[p]=ei[m[0]][m[1]];hm[ph[p]].add(p);em[pe[p]].add(p);}
 array<int,5> p={0,1,2,3,4};vector<array<View,5>> raw;set<View> vs;
 do{array<View,5>a;for(int j=0;j<5;j++){a[j]={j?p[j-1]:-1,p[j],j<4?p[j+1]:-1};vs.insert(a[j]);}raw.push_back(a);}while(next_permutation(p.begin(),p.end()));
 assert(vs.size()==100);map<View,int> ids;int i=0,j=0;for(auto v:vs){ids[v]=i;interior[i]=v[0]>=0&&v[2]>=0;if(interior[i])marked[i]=(mask>>j++)&1;i++;}assert(j==60);
 for(auto a:raw){array<int,5>s;int k=seats.size();for(int j=0;j<5;j++){int v=ids[a[j]];pos[v][stars[v].size()]=j;stars[v].push_back(k);s[j]=v;}seats.push_back(s);}
 int cnt=0;for(int s=0;s<120;s++)for(int t=0;t<120;t++)if(s!=t){vector<pair<int,int>> q;int n=1;for(int i=0;i<5;i++)for(int j=0;j<5;j++)if(seats[s][i]==seats[t][j]){q.push_back({i,j});n*=3;}if(q.empty())continue;
 Edge a;a.dst=t;a.from.resize(n);a.to.resize(n);for(int p=0;p<243;p++){int u=0,v=0;for(auto[i,j]:q){u=3*u+pat[p][i];v=3*v+pat[p][j];}a.from[u].add(p);a.to[v].add(p);}edges[s].push_back(move(a));cnt++;}
 assert(cnt==2520);for(auto&s:stars)assert(s.size()==6);
}
U labels(B b,B* masks,int n){U r=0;for(int h=0;h<n;h++)if((b&masks[h]).any())r|=1u<<h;return r;}
B keep(B b,U u,B* masks){B r;while(u){int h=bit(u);u&=u-1;r|=masks[h];}return b&r;}
bool hall(U a[6]){U u[64]={},ban[6]={};for(int m=1;m<64;m++){int k=bit(m);u[m]=u[m&(m-1)]|a[k];int p=pc(u[m]),q=pc(m);if(p<q)return false;if(p==q)for(int j=0;j<6;j++)if(!(m>>j&1))ban[j]|=u[m];}for(int j=0;j<6;j++){a[j]&=~ban[j];assert(a[j]);}return true;}
using Rows=vector<L>;
bool nonempty(const Rows&r){for(L x:r)if(x)return true;return false;}
int nrows(const Rows&r){int n=0;for(L x:r)n+=__builtin_popcountll(x);return n;}
struct Key{B pats;Rows rows;};
struct Table{int n=0,nw=0;Rows full;vector<Key> keys[120];vector<int> active;vector<int> ids;vector<string> words;
 Table(vector<int> I,vector<string> W):n(I.size()),nw((n+63)/64),full(nw,~0ull),ids(move(I)),words(move(W)){
 assert(n>0);if(n%64)full.back()=(1ull<<(n%64))-1;
 for(int s=0;s<120;s++){vector<int> j;for(int k=0;k<5;k++)if(words[0][seats[s][k]]!='-')j.push_back(k);if(j.empty())continue;
 map<int,int> idx;for(int r=0;r<n;r++){int k=0;for(int p:j){char c=words[r][seats[s][p]];assert(c>='0'&&c<='2');k=k*3+c-'0';}if(!idx.count(k)){idx[k]=keys[s].size();keys[s].push_back({B{},Rows(nw)});}keys[s][idx[k]].rows[r/64]|=1ull<<(r%64);}
 for(int p=0;p<243;p++){int k=0;for(int a:j)k=3*k+pat[p][a];auto it=idx.find(k);if(it!=idx.end())keys[s][it->second].pats.add(p);}active.push_back(s);
 }
 }
};
struct State{
 B d[120];bool dirty[120],sd[100];int reason=0;const Table*t=nullptr;Rows rows;bool td=false;
 bool tableFrom(int s){if(!t)return true;for(auto&k:t->keys[s])if(!(d[s]&k.pats).any()){for(int i=0;i<t->nw;i++){L z=rows[i]&~k.rows[i];if(z!=rows[i]){rows[i]=z;td=true;}}}return nonempty(rows);}
 bool tableTo(){if(!t)return true;td=false;for(int s:t->active){B ok;for(auto&k:t->keys[s]){bool a=false;for(int i=0;i<t->nw;i++)if(rows[i]&k.rows[i]){a=true;break;}if(a)ok|=k.pats;}if(!set(s,ok))return false;}return true;}
 void initTable(const Table& a){t=&a;rows=a.full;td=true;string w(100,'-');for(int v=0;v<100;v++){char c=a.words[0][v];bool same=true;for(auto&x:a.words)if(x[v]!=c){same=false;break;}if(same)w[v]=c;}init(w);}
 bool set(int s,B b){B q=d[s]&b;if(q==d[s])return true;if(!q.any())return false;d[s]=q;dirty[s]=true;for(int v:seats[s])sd[v]=true;return true;}
 bool arc(int s,const Edge&e){B ok;for(int k=0;k<(int)e.from.size();k++){B q=d[s]&e.from[k];int p=q.first();if(p<0)continue;int h=ph[p];if((q-hm[h]).any())ok|=e.to[k];else ok|=e.to[k]-hm[h];}return set(e.dst,ok);}
 bool star(int v,int mode){B ok[6];for(int c=0;c<3;c++){B b[6];U a[6];bool z=true;for(int i=0;i<6;i++){b[i]=d[stars[v][i]]&cm[pos[v][i]][c];a[i]=labels(b[i],hm,21);if(!a[i]){z=false;break;}}
  if(!z||!hall(a))continue;
  for(int i=0;i<6;i++)b[i]=keep(b[i],a[i],hm);
  if(interior[v]&&mode>=1){U ep[6];for(int i=0;i<6;i++)ep[i]=labels(b[i],em,6);
   if(marked[v]){U h=63;for(auto x:ep)h&=x;if(!h)continue;for(int i=0;i<6;i++)b[i]=keep(b[i],h,em);}
   else{for(int i=0;i<6;i++){U h=0;bool same=true;for(int j=0;j<6;j++)if(j!=i){if(pc(ep[j])!=1||(h&&h!=ep[j])){same=false;break;}h=ep[j];}if(same)b[i]=b[i]-em[bit(h)];if(!b[i].any())z=false;}if(!z)continue;}
  }for(int i=0;i<6;i++)ok[i]|=b[i];
 }for(int i=0;i<6;i++)if(!set(stars[v][i],ok[i]))return false;return true;}
 void init(const string&w){for(int s=0;s<120;s++){d[s]=all;for(int j=0;j<5;j++){char c=w[seats[s][j]];if(c!='-')d[s]=d[s]&cm[j][c-'0'];}dirty[s]=true;}for(bool&x:sd)x=true;}
 bool prop(int mode){for(;;){bool any=false;for(int s=0;s<120;s++)if(dirty[s]){dirty[s]=false;any=true;if(!d[s].any()){reason=1;return false;}if(!tableFrom(s)){reason=4;return false;}for(auto&e:edges[s])if(!arc(s,e)){reason=2;return false;}}if(td){any=true;if(!tableTo()){reason=4;return false;}}for(int v=0;v<100;v++)if(sd[v]){sd[v]=false;any=true;if(!star(v,mode)){reason=3;return false;}}if(!any)return true;}}
};
// The returned row set covers every possible solution within this node.
// A cap or a full leaf preserves rows; only contradictory branches remove them.
Rows dfs(State s,int mode,int& nodes,int budget){if(nodes>=budget)return s.rows;++nodes;if(!s.prop(mode))return Rows(s.rows.size());
 int best=99,score=-1,which=-1;bool ish=false;U dom=0;
 for(int v=0;v<100;v++){int t=stars[v][0],j=pos[v][0];U a=labels(s.d[t],cm[j],3);int n=pc(a);if(n<2)continue;int q=0;for(int t:stars[v])q+=243-s.d[t].count();if(n<best||(n==best&&q>score)){best=n;score=q;which=v;ish=false;dom=a;}}
 for(int t=0;t<120;t++){U a=labels(s.d[t],hm,21);int n=pc(a);if(n<2||n>best)continue;int q=6*(243-s.d[t].count());if(n<best||(n==best&&q>score)){best=n;score=q;which=t;ish=true;dom=a;}}
 if(which<0)return s.rows;
 Rows left(s.rows.size());while(dom){int k=bit(dom);dom&=dom-1;State z=s;bool ok;if(ish)ok=z.set(which,hm[k]);else ok=z.set(stars[which][0],cm[pos[which][0]][k]);if(ok){Rows u=dfs(z,mode,nodes,budget);for(int i=0;i<(int)left.size();i++)left[i]|=u[i];}if(left==s.rows)break;}return left;
}
int main(int argc,char**argv){assert(argc>=5);prep(stoull(argv[1]));ifstream f(argv[2]);ofstream o(argv[3]);int budget=stoi(argv[4]),mode=argc>5?stoi(argv[5]):1;vector<int> ids;vector<string> words;int id;string w;while(f>>id>>w){assert(w.size()==100);ids.push_back(id);words.push_back(w);}Table table(ids,words);State s;s.initTable(table);int nodes=0;Rows left=dfs(s,mode,nodes,budget);for(int i=0;i<table.n;i++)o<<ids[i]<<' '<<((left[i/64]>>(i%64))&1)<<'\n';cout<<"rows "<<table.n<<" remain "<<nrows(left)<<" nodes "<<nodes<<"\n";
}
