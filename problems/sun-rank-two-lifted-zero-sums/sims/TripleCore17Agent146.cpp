// Exact bound on capped mass of rigid lists with a large triple core.
// Compile with -DRIGID_K=5 or 6. Arguments: core size, excluded mass cutoff.
#include <array>
#include <vector>
#include <algorithm>
#include <cstdio>
#include <cstdint>
#include <bitset>
#include <numeric>
#include <cstdlib>
using namespace std;
#ifndef RIGID_K
#define RIGID_K 6
#endif
constexpr int P=17,N=P*P,K=RIGID_K,MAX=15;
int inv[P],diff[N][N];int mod(int x){x%=P;return x<0?x+P:x;}
struct Row{array<int,MAX+2>a{};};
// Fixed variable indices: actual carry variables 0..MAX-1; RHS at MAX,MAX+1.
struct Sys{array<Row,MAX> piv{};array<bool,MAX> used{};int n,rank=0;explicit Sys(int n):n(n){}bool add(Row r){for(int i=0;i<n;++i)if(r.a[i]){int k=r.a[i];if(used[i]){for(int j=i;j<n;++j)r.a[j]=mod(r.a[j]-k*piv[i].a[j]);for(int j=MAX;j<MAX+2;++j)r.a[j]=mod(r.a[j]-k*piv[i].a[j]);}else{for(int j=i;j<n;++j)r.a[j]=mod(r.a[j]*inv[k]);for(int j=MAX;j<MAX+2;++j)r.a[j]=mod(r.a[j]*inv[k]);piv[i]=r;used[i]=1;rank++;return 1;}}return !r.a[MAX]&&!r.a[MAX+1];}};
struct Ref{bool used=false;array<unsigned char,MAX+3> c{};int sx=0,sy=0;};
struct Core{
 const vector<int>& X;int n;Sys sys;array<array<Ref,N>,K+1> ref{};array<unsigned char,MAX+3> c{};Core(const vector<int>&x):X(x),n(x.size()),sys(n-3){}
 bool addEq(const Ref& a,const Ref& b,Sys&s){Row r;for(int j=3;j<MAX+3;++j)r.a[j-3]=mod(int(a.c[j])-b.c[j]);r.a[MAX]=mod((b.sx-a.sx)/P);r.a[MAX+1]=mod((b.sy-a.sy)/P);return s.add(r);}
 bool visit(int i,int k,int rem,int sx,int sy){if(i==n){if(rem)return true;int key=(sx%P)*P+sy%P;auto&r=ref[k][key];Ref a{true,c,sx,sy};if(!r.used){r=a;return true;}return addEq(a,r,sys);}for(int a=max(0,rem-3*(n-i-1));a<=min(3,rem);++a){c[i]=a;if(!visit(i+1,k,rem-a,sx+a*(X[i]/P),sy+a*(X[i]%P)))return false;}return true;}
 bool check(){for(int k=0;k<=K;++k)if(!visit(0,k,k,0,0))return false;return true;}
 int maxheight(int v){Sys s=sys;s.n=n-2;int x=v/P,y=v%P;array<array<Ref,N>,K+1> ext=ref;
  for(int h=1;h<=3;++h){for(int k=h;k<=K;++k){for(const auto&r:ref[k-h])if(r.used){Ref a=r;a.c[n]=h;a.sx+=h*x;a.sy+=h*y;int key=(a.sx%P)*P+a.sy%P;auto&b=ext[k][key];if(!b.used)b=a;else if(!addEq(a,b,s))return h-1;}}}return 3;}
};
bool canonical(const vector<int>& X){int n=X.size();if(n<4)return true;vector<int>v;v.reserve(n-3);for(int i=0;i<n;++i)for(int j=0;j<n;++j)if(j!=i)for(int k=0;k<n;++k)if(k!=i&&k!=j){int a=X[i],b=diff[X[j]][a],c=diff[X[k]][a];int det=mod((c/P)*(b%P)-(b/P)*(c%P));if(!det)continue;int z=inv[det];v.clear();for(int l=0;l<n;++l)if(l!=i&&l!=j&&l!=k){int d=diff[X[l]][a];int px=mod(z*((d/P)*(b%P)-(b/P)*(d%P))),py=mod(z*((c/P)*(d%P)-(d/P)*(c%P)));int t=px*P+py;if(t<X[3])return false;v.push_back(t);}sort(v.begin(),v.end());if(lexicographical_compare(v.begin(),v.end(),X.begin()+3,X.end()))return false;}return true;}

constexpr int Q=P*P,V=3*N;
int modq(int x){x%=Q;return x<0?x+Q:x;}int iq[7];
int encode(int x,int y){return modq(x)*Q+modq(y);}int addl(int a,int b){return encode(a/Q+b/Q,a%Q+b%Q);}int subl(int a,int b){return encode(a/Q-b/Q,a%Q-b%Q);}int scale(int a,int k){return encode((a/Q)*k,(a%Q)*k);}int residue(int a){return (a/Q%P)*P+a%Q%P;}
using Table=array<array<int,N>,K+1>;
struct Candidate{int v,h,l;};
// Compute every consistent height and its forced lift (if any), with a
// full-rank normalized core. Store one representative as (count, core lift).
vector<Candidate> candidates(const Table&base,const vector<int>&X){vector<Candidate> out;
 for(int v=0;v<N;++v)if(find(X.begin(),X.end(),v)==X.end()){
  array<array<int,N>,K+1> cnt;Table val=base;for(auto&r:cnt)r.fill(0);int forced=-1;bool ok=true;
  for(int h=1;h<=3&&ok;++h){for(int k=h;k<=K&&ok;++k)for(int r=0;r<N;++r)if(base[k-h][r]>=0){int x=(r/P+h*(v/P))%P,y=(r%P+h*(v%P))%P,s=x*P+y;
   if(val[k][s]<0){val[k][s]=base[k-h][r];cnt[k][s]=h;continue;}
   int d=h-cnt[k][s];if(!d){if(val[k][s]!=base[k-h][r]){ok=false;break;}continue;}
   // (h-cnt)*L(v) = stored core lift - new core lift; d in 1..3.
   int l=scale(subl(val[k][s],base[k-h][r]),iq[d]);if(residue(l)!=v||(forced>=0&&l!=forced)){ok=false;break;}forced=l;
  }if(ok)out.push_back({v,h,forced});}
 }return out;
}
bool extend(const Table&base,int lift,int h,Table&out){out=base;int v=residue(lift);for(int c=1;c<=h;++c){int ll=scale(lift,c);for(int k=c;k<=K;++k)for(int r=0;r<N;++r)if(base[k-c][r]>=0){int s=((r/P+c*(v/P))%P)*P+(r%P+c*(v%P))%P;int l=addl(base[k-c][r],ll);if(out[k][s]<0)out[k][s]=l;else if(out[k][s]!=l)return false;}}return true;}
int target=10,best=0,best_individual=0;uint64_t nodes[MAX+1]{},tests=0,rejected=0,cores=0,clnodes=0,freecores=0;bool exceed=false;int cutoff=78;
struct Clique{
 vector<Candidate> v;vector<bitset<V>> adj;int best=0,limit;bool stop=false;
 Clique(vector<Candidate> c,int limit):v(move(c)),limit(limit){adj.resize(v.size());}
 void build(const Table&base){vector<Table> ext(v.size());for(int i=0;i<(int)v.size();++i)if(v[i].l>=0&&!extend(base,v[i].l,v[i].h,ext[i]))abort();
  Table tmp;for(int i=0;i<(int)v.size();++i)for(int j=0;j<i;++j)if(v[i].v!=v[j].v&&(v[i].l<0||v[j].l<0||extend(ext[i],v[j].l,v[j].h,tmp))){adj[i].set(j);adj[j].set(i);}
  vector<int> p(v.size());iota(p.begin(),p.end(),0);sort(p.begin(),p.end(),[&](int a,int b){int da=adj[a].count(),db=adj[b].count();return da!=db?da>db:v[a].h>v[b].h;});vector<Candidate>nv;vector<bitset<V>>na(v.size());for(int i:p)nv.push_back(v[i]);for(int i=0;i<(int)p.size();++i)for(int j=0;j<(int)p.size();++j)if(adj[p[i]][p[j]])na[i].set(j);v=move(nv);adj=move(na);
 }
 void color(const bitset<V>&p,vector<int>&ord,vector<int>&bnd){bitset<V>q=p;int bound=0;while(q.any()){bitset<V>a=q;vector<int>c;int w=0;for(int i=0;i<(int)v.size();++i)if(a[i]){c.push_back(i);q.reset(i);a.reset(i);a&=~adj[i];w=max(w,v[i].h);}bound+=w;for(int i:c){ord.push_back(i);bnd.push_back(bound);}}}
 void dfs(bitset<V>p,int w){++clnodes;if(w>best){best=w;if(w>=limit){stop=true;return;}}vector<int>ord,bnd;color(p,ord,bnd);for(int i=(int)ord.size()-1;i>=0;--i){if(stop||w+bnd[i]<=best)return;int x=ord[i];dfs(p&adj[x],w+v[x].h);p.reset(x);}}
 int run(){bitset<V>p;for(int i=0;i<(int)v.size();++i)p.set(i);dfs(p,0);return best;}
};
void evaluate(const vector<int>& X){++cores;Core c(X);if(!c.check())abort();int mass=3*X.size();vector<pair<int,int>> ext;for(int v=0;v<N;++v)if(find(X.begin(),X.end(),v)==X.end()){int h=c.maxheight(v);if(h){mass+=h;ext.push_back({v,h});}}
 best_individual=max(best_individual,mass);int bound=mass;
 if(mass>=cutoff){if(c.sys.rank!=c.sys.n){++freecores;exceed=true;printf("FAIL free core with individual bound %d rank %d/%d\n",mass,c.sys.rank,c.sys.n);return;}
  array<int,MAX+3>lx{},ly{};lx[2]=1;ly[1]=1;for(int i=c.sys.n-1;i>=0;--i){auto&r=c.sys.piv[i].a;int x=r[MAX],y=r[MAX+1];for(int j=i+1;j<c.sys.n;++j){x-=r[j]*(lx[j+3]-X[j+3]/P)/P;y-=r[j]*(ly[j+3]-X[j+3]%P)/P;}lx[i+3]=X[i+3]/P+P*mod(x);ly[i+3]=X[i+3]%P+P*mod(y);}
  Table base;for(auto&r:base)r.fill(-1);for(int k=0;k<=K;++k)for(int r=0;r<N;++r)if(c.ref[k][r].used){int x=0,y=0;for(int j=0;j<(int)X.size();++j){x+=c.ref[k][r].c[j]*lx[j];y+=c.ref[k][r].c[j]*ly[j];}base[k][r]=encode(x,y);if(residue(base[k][r])!=r)abort();}
  auto cand=candidates(base,X);int mm=3*X.size();for(int i=0;i<(int)cand.size();++i)if(i+1==(int)cand.size()||cand[i+1].v!=cand[i].v)mm+=cand[i].h;if(mm!=mass){printf("mismatch %d %d\n",mm,mass);abort();}
  Clique cl(move(cand),cutoff-3*X.size());cl.build(base);bound=3*X.size()+cl.run();if(cl.stop)exceed=true;
 }
 if(bound>best){best=bound;printf("best cap3 mass bound %d (individual %d) core %llu rank %d; clique nodes %llu\n",best,mass,(unsigned long long)cores,c.sys.rank,(unsigned long long)clnodes);fflush(stdout);}if(exceed){printf("FAIL reaches %d core:",cutoff);for(int v:X)printf(" (%d,%d)",v/P,v%P);puts("");fflush(stdout);}if(cores%100==0){printf("cores %llu tests %llu best %d individual %d clique %llu\n",(unsigned long long)cores,(unsigned long long)tests,best,best_individual,(unsigned long long)clnodes);fflush(stdout);}}
void search(vector<int>& X,const vector<int>& C){int n=X.size();++nodes[n];if(n==target){evaluate(X);return;}vector<int>F;for(int v:C){X.push_back(v);++tests;if(Core(X).check())F.push_back(v);else ++rejected;X.pop_back();}for(int i=0;i<(int)F.size();++i){if(n+(int)F.size()-i<target||exceed)break;X.push_back(F[i]);if(canonical(X)){vector<int>next(F.begin()+i+1,F.end());search(X,next);}X.pop_back();}}
int main(int argc,char**argv){if(argc>1)target=atoi(argv[1]);if(argc>2)cutoff=atoi(argv[2]);if(target<4||target>MAX||cutoff<=3*target)return 2;for(int a=1;a<P;++a)for(int b=1;b<P;++b)if(a*b%P==1)inv[a]=b;for(int d=1;d<=6;++d)for(int b=1;b<Q;++b)if(d*b%Q==1)iq[d]=b;for(int a=0;a<N;++a)for(int b=0;b<N;++b)diff[a][b]=mod(a/P-b/P)*P+mod(a%P-b%P);vector<int>X{0,1,P},C;for(int v=2;v<N;++v)if(v!=P)C.push_back(v);search(X,C);printf("target=%d cores=%llu best=%d tests=%llu rejected=%llu exceed=%d clique=%llu\n",target,(unsigned long long)cores,best,(unsigned long long)tests,(unsigned long long)rejected,exceed,(unsigned long long)clnodes);for(int n=3;n<=target;++n)printf("n=%d nodes=%llu\n",n,(unsigned long long)nodes[n]);if(K==6&&target==10&&cutoff==70&&(cores!=243||tests!=196529||rejected!=175706||best!=69))return 3;return exceed?1:0;}
