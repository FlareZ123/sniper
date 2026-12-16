#define main k8_main
#include "k8_complete_agent50.cpp"
#undef main
#include <map>
namespace three {
using A6=array<int,6>;using Key=array<int,7>;
struct M3{A6 q;U edges;};vector<M3> ms;U ebit[6][6],orig;
void gm(A6 a,int d,U used){if(d==6){U b=0;for(int i=0;i<6;i+=2)b|=ebit[a[i]][a[i+1]];ms.push_back({a,b});return;}int x=ct(63^used);a[d]=x;used|=1u<<x;for(int y=x+1;y<6;y++)if(!(used>>y&1)){a[d+1]=y;gm(a,d+2,used|(1<<y));}}
bool hall(const A6&m,const A6&q){for(int flip=0;flip<2;flip++){int a=m[q[0^flip]],b=m[q[1^flip]],c=m[q[2]],d=m[q[3]],e=m[q[4]],f=m[q[5]];int S[4]={127^(a|c|e),127^(a|d|f),127^(b|c|f),127^(b|d|e)};bool yes=true;for(int k=1;k<16;k++){int u=0;for(int j=0;j<4;j++)if(k>>j&1)u|=S[j];if(pc(u)<pc(k)){yes=false;break;}}if(yes)return true;}return false;}
G color(const A6&m,U red){G g(13);for(int i=0;i<7;i++)for(int j=i+1;j<7;j++)add(g,i,j);for(int i=0;i<6;i++){for(int j=0;j<7;j++)if(m[i]>>j&1)add(g,7+i,j);for(int j=0;j<i;j++)if(red&ebit[i][j])add(g,7+i,7+j);}return g;}
A6 canonA(const A6&m,const A6&v){array<int,7> cols{};for(int j=0;j<7;j++)for(int i=0;i<6;i++)if(m[v[i]]>>j&1)cols[j]|=1<<(5-i);sort(cols.begin(),cols.end(),greater<int>());A6 a{};for(int j=0;j<7;j++)for(int i=0;i<6;i++)if(cols[j]>>(5-i)&1)a[i]|=1<<j;return a;}
vector<A6> matchperms, allperms;
U permred(U red,const A6&v){U c=0;for(int i=0;i<6;i++)for(int j=i+1;j<6;j++)if(red&ebit[v[i]][v[j]])c|=ebit[i][j];return c;}
set<A6> profiles3;set<Key> bases3;W total=0,bad=0,allsols=0,nodes=0;
void allsol(const A6&m,const vector<U>&clauses,U red,U blue){nodes++;U choose=0;int best=100;for(U c:clauses)if(!(c&red)){U z=c&~blue;int n=pc(z);if(!n)return;if(n<best){best=n;choose=z;}}if(!choose){auto g=color(m,red);if(hasP(g))return;if(!hasP(co(g))){U free=32767&~(red|blue);if(!free){allsols++;Key key;key.fill(100000);for(const auto&v:allperms){auto a=canonA(m,v);Key k;copy(a.begin(),a.end(),k.begin());k[6]=permred(red,v);key=min(key,k);}bases3.insert(key);return;}U b=free&-free;allsol(m,clauses,red|b,blue);allsol(m,clauses,red,blue|b);return;}
 U free=32767&~(red|blue);if(!free)return;choose=free&-free;allsol(m,clauses,red|choose,blue);allsol(m,clauses,red,blue|choose);return;}
while(choose){U b=choose&-choose;choose^=b;allsol(m,clauses,red|b,blue);blue|=b;}}
void handle(const A6&m){total++;if(hall(m,{0,1,2,3,4,5}))return;bad++;A6 key;key.fill(128);for(const auto&v:matchperms)key=min(key,canonA(m,v));if(!profiles3.insert(key).second)return;vector<U> clauses;for(auto &a:ms)if(hall(key,a.q))clauses.push_back(a.edges);allsol(key,clauses,0,orig);}
void rec(A6 m,int d,const vector<int>&blocks){if(d==6){handle(m);return;}auto go=[&](auto&&self,int i,int left,int mask)->void{if(i==(int)blocks.size()){vector<int> b;for(int z:blocks){if(z&mask)b.push_back(z&mask);if(z&~mask)b.push_back(z&~mask);}m[d]=mask;rec(m,d+1,b);return;}int z=blocks[i],s=0;for(int k=0;k<=left;k++){self(self,i+1,left-k,mask|s);if(!z)break;int bit=z&-z;z^=bit;s|=bit;}};go(go,0,2,0);}
vector<Key> gen3(){init();int p=0;for(int i=0;i<6;i++)for(int j=i+1;j<6;j++)ebit[i][j]=ebit[j][i]=1u<<p++;for(int i=0;i<6;i+=2)orig|=ebit[i][i+1];gm({},0,0);A6 v{0,1,2,3,4,5};do{allperms.push_back(v);if(v[0]/2==v[1]/2&&v[2]/2==v[3]/2&&v[4]/2==v[5]/2)matchperms.push_back(v);}while(next_permutation(v.begin(),v.end()));rec({},0,{127});cerr<<"total "<<total<<" bad "<<bad<<" canonical profiles3 "<<profiles3.size()<<" sols "<<allsols<<" bases3 "<<bases3.size()<<" nodes "<<nodes<<endl;assert(total==261352&&bad==1521&&profiles3.size()==125&&allsols==14904&&bases3.size()==3770&&nodes==56214);return vector<Key>(bases3.begin(),bases3.end());}
}
using Key=three::Key;
bool clique(const G&g,U a,int k){if(!k)return true;if(pc(a)<k)return false;while(pc(a)>=k){int x=ct(a);a^=1u<<x;if(clique(g,a&g[x],k-1))return true;}return false;}
G base3(const Key&k){G r(13);for(int i=0;i<7;i++)for(int j=i+1;j<7;j++)add(r,i,j);for(int i=0;i<6;i++)for(int j=0;j<7;j++)if(k[i]>>j&1)add(r,i+7,j);int p=0;for(int i=0;i<6;i++)for(int j=i+1;j<6;j++,p++)if(k[6]>>p&1)add(r,7+i,7+j);return r;}
bool allowed(G&r,U m,U low){auto g=append(r,m);auto b=co(g);int n=r.size();if(pc(m&127)<=2)low|=1u<<n;if(mat(b,low,4)||clique(g,g[n],7)||clique(b,b[n],7)||newP(g)||newP(b))return false;r=move(g);return true;}
struct Ext3{G r;vector<U> v;vector<vector<unsigned char>> pairOK;int K=0,best=0;W nodes[10]{},trials[10]{};vector<int> chosen;G witness;U initialLow=8064;bool dead=false;
 Ext3(const Key&key):r(base3(key)){assert(!hasP(r)&&!hasP(co(r)));assert(mat(co(r),initialLow,3));if(clique(r,(1u<<13)-1,8)||clique(co(r),(1u<<13)-1,8)){dead=true;return;}for(U m=0;m<(1u<<13);m++){G q=r;if(allowed(q,m,initialLow))v.push_back(m);}K=v.size();}
 unsigned char pair(int i,int j){auto&c=pairOK[i][j];if(c!=255)return c;G q=append(r,v[i]),z=q;U low=initialLow|((pc(v[i]&127)<=2)?(1u<<13):0);int p=0;if(allowed(z,v[j],low))p|=1;z=q;if(allowed(z,v[j]|(1u<<13),low))p|=2;return c=pairOK[j][i]=p;}
 bool rec(const G&g,U low,const vector<int>&cand){int d=chosen.size();nodes[d]++;best=max(best,d);if(d==9){witness=g;return true;}for(int i:cand){vector<int>nc;for(int j:cand)if(j>=i&&pair(i,j))nc.push_back(j);auto f=[&](auto&&self,int j,U m)->bool{if(j==d){trials[d]++;auto q=g;if(d>=2&&!allowed(q,v[i]|(m<<13),low))return false;if(d<2)q=append(g,v[i]|(m<<13));chosen.push_back(i);if(rec(q,low|((pc(v[i]&127)<=2)?(1u<<(13+d)):0),nc))return true;chosen.pop_back();return false;}for(int c=0;c<2;c++)if(pair(chosen[j],i)>>c&1)if(self(self,j+1,m|(U(c)<<j)))return true;return false;};if(f(f,0,0))return true;}return false;}
 bool run(){if(dead)return false;pairOK.assign(K,vector<unsigned char>(K,255));vector<int>c(v.size());for(int i=0;i<(int)c.size();i++)c[i]=i;return rec(r,initialLow,c);}
};
int main(int argc,char**argv){auto bases=three::gen3();int lo=argc>1?stoi(argv[1]):1,hi=argc>2?stoi(argv[2]):3770;assert(1<=lo&&lo<=hi&&hi<=3770);for(int id=lo;id<=hi;id++){Ext3 e(bases[id-1]);bool pass=e.run();assert(!pass&&e.best<=5);cout<<id<<" types "<<e.K<<" dead "<<e.dead<<" max "<<e.best<<" pass "<<pass<<" nodes ";for(int j=0;j<=e.best;j++)cout<<e.nodes[j]<<",";cout<<" trials ";for(int j=0;j<=e.best;j++)cout<<e.trials[j]<<",";cout<<endl;}return 0;}
