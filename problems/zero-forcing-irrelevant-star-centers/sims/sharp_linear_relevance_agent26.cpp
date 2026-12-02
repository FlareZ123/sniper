#include <bits/stdc++.h>
using namespace std; using U=uint64_t;
struct Type {int k,h,e; vector<U> b, inner, port, ext, extport;};
struct R {U mask; long long candidates,certs;};
static inline int pc(U x){return __builtin_popcountll(x);}
static inline int ct(U x){return __builtin_ctzll(x);}
static bool fort(const vector<U>& adj,U F,U full){if(!F)return false; for(U q=full^F;q;q&=q-1){int i=ct(q); if(pc(adj[i]&F)==1)return false;}return true;}
static bool clears(const vector<U>& adj,U F,int v,U full){U w=F&~(1ULL<<v);while(w){U f=0;for(U q=full^w;q;q&=q-1){U a=adj[ct(q)]&w;if(a && !(a&(a-1)))f|=a;}if(!f)return false;w&=~f;}return true;}
static R solve(const Type&t,int m){int k=t.k,h=t.h,e=t.e,n=k+e+m*h;assert(n<=63);U full=(1ULL<<n)-1, alltype=(1ULL<<(k+e+h))-1;vector<U>a(n);auto edge=[&](int i,int j){a[i]|=1ULL<<j;a[j]|=1ULL<<i;};for(int i=0;i<k;i++)for(int j=0;j<i;j++)if(t.b[i]>>j&1)edge(i,j);for(int i=0;i<e;i++){for(int j=0;j<i;j++)if(t.ext[i]>>j&1)edge(k+i,k+j);for(int j=0;j<k;j++)if(t.extport[i]>>j&1)edge(k+i,j);}for(int c=0;c<m;c++)for(int i=0;i<h;i++){int v=k+e+c*h+i;for(int j=0;j<i;j++)if(t.inner[i]>>j&1)edge(v,k+e+c*h+j);for(int j=0;j<k;j++)if(t.port[i]>>j&1)edge(v,j);}
 U rel=0; long long cand=0,cert=0;vector<int>choice(m);int M=1<<h;for(int T=0;T<(1<<k)&&rel!=alltype;T++){
  vector<int> allowed;for(int S=0;S<M;S++){bool ok=1;for(int i=0;i<h;i++)if(!(S>>i&1)&&pc(t.inner[i]&S)+pc(t.port[i]&T)==1){ok=0;break;}if(ok)allowed.push_back(S);}
  for(int E=0;E<(1<<e)&&rel!=alltype;E++){
   bool ok=1;for(int i=0;i<e;i++)if(!(E>>i&1)&&pc(t.ext[i]&E)+pc(t.extport[i]&T)==1){ok=0;break;}if(!ok)continue;
   U base=T|(U(E)<<k);function<void(int,int,U,U)> dfs=[&](int c,int l,U F,U typ){if(rel==alltype)return;if(c==m){if(!(typ&~rel)||!fort(a,F,full))return;cand++;U newtyp=typ&~rel;for(U q=newtyp&((1ULL<<(k+e))-1);q;q&=q-1){int v=ct(q);cert++;if(clears(a,F,v,full))rel|=1ULL<<v;}for(int p=0;p<m;p++){if(p && choice[p]==choice[p-1])continue;for(int S=choice[p];S;S&=S-1){int i=ct(S),v=k+e+p*h+i;U bit=1ULL<<(k+e+i);if(rel&bit)continue;cert++;if(clears(a,F,v,full))rel|=bit;}}return;}for(int j=l;j<(int)allowed.size();j++){int s=allowed[j];choice[c]=s;dfs(c+1,j,F|(U(s)<<(k+e+c*h)),typ|(U(s)<<(k+e)));if(rel==alltype)return;}};dfs(0,0,base,base);
  }
 }return {rel,cand,cert};}
static vector<U> graph(int n,U mask){vector<U>a(n);int b=0;for(int i=0;i<n;i++)for(int j=0;j<i;j++,b++)if(mask>>b&1)a[i]|=1ULL<<j,a[j]|=1ULL<<i;return a;}
static bool connected(vector<U>a){U r=1,old=0;while(r!=old){old=r;for(U q=r;q;q&=q-1)r|=a[ct(q)];}return pc(r)==(int)a.size();}
static void dump(const Type&t,int m,R x,R y){cout<<"WITNESS k="<<t.k<<" h="<<t.h<<" e="<<t.e<<" m="<<m<<" rel="<<x.mask<<","<<y.mask<<"\n";for(auto a:{t.b,t.inner,t.port,t.ext,t.extport}){for(auto v:a)cout<<v<<' ';cout<<'\n';}cout.flush();}
int main(int argc,char**argv){int k=argc>1?atoi(argv[1]):2, trials=argc>2?atoi(argv[2]):1000,mode=argc>3?atoi(argv[3]):0;mt19937_64 rng(20261202+k);long long cases=0,can=0,cert=0;map<int,long long>dif;auto test=[&](const Type&t){R last=solve(t,1);can+=last.candidates;cert+=last.certs;for(int m=2;m<=2*k+1;m++){R cur=solve(t,m);can+=cur.candidates;cert+=cur.certs;cases++;if(last.mask!=cur.mask){if(++dif[m]<=8)dump(t,m,last,cur);}if(m>k+1)assert(last.mask==cur.mask);last=cur;}};
 if(mode==0){for(int h=1;h<=3;h++)for(U hg=0;hg<(1ULL<<(h*(h-1)/2));hg++){auto a=graph(h,hg);if(!connected(a))continue;for(U bg=0;bg<(1ULL<<(k*(k-1)/2));bg++)for(U p=1;p<(1ULL<<(k*h));p++){Type t{k,h,0,graph(k,bg),a,{}, {},{}};for(int i=0;i<h;i++)t.port.push_back((p>>(k*i))&((1ULL<<k)-1));test(t);}}}
 else {for(int tr=0;tr<trials;tr++){int h=1+rng()%4,e=rng()%5;if(k+e+h*(2*k+1)>63)continue;vector<U>inner;do{inner=graph(h,rng()&((1ULL<<(h*(h-1)/2))-1));}while(!connected(inner));Type t{k,h,e,graph(k,rng()),inner,{},graph(e,rng()),{}};for(int i=0;i<h;i++)t.port.push_back(rng()&((1ULL<<k)-1));for(int i=0;i<e;i++)t.extport.push_back(rng()&((1ULL<<k)-1));test(t);if((tr+1)%100==0)cerr<<"tr="<<tr+1<<" cases="<<cases<<" cand="<<can<<"\n";}}
 cout<<"PASS k="<<k<<" cases="<<cases<<" candidates="<<can<<" certs="<<cert<<" differences:";for(auto [m,v]:dif)cout<<' '<<m<<':'<<v;cout<<'\n';}
