#include <bits/stdc++.h>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std; using I=long long; using B=boost::multiprecision::cpp_int;
constexpr int K=16,L=1<<23; using Z=array<int,K>;
const pair<int,int> dirs[K]={{1,0},{-1,0},{0,1},{0,-1},{1,1},{1,-1},{-1,1},{-1,-1},{2,1},{2,-1},{-2,1},{-2,-1},{1,2},{1,-2},{-1,2},{-1,-2}};
int m=5,r=12,N=512; B powi(int a,int b){B t=1;while(b--)t*=a;return t;}
int ub(int s,int a){assert(0<=s&&s<=a);if(s==0||s==a)return L;B rhs=B(L)*L*powi(s,s)*powi(a-s,a-s),den=powi(a,a);int l=0,h=L;while(l<h){int z=(l+h)/2;if(B(z)*z*den>=rhs)h=z;else l=z+1;}return l;}
struct Cx{I x,y;Cx operator*(const Cx&b)const{return {(x*b.x-y*b.y)/L,(x*b.y+y*b.x)/L};}};
struct Cell {vector<Z> low;Cell():low((m+1)*(r+1)*(r+1)){};Z& at(int s,int lo,int hi){return low[(s*(r+1)+lo)*(r+1)+hi];}};
vector<Cell> cells; int derv[20][20];
void init(){for(int a=1;a<=r;a++)for(int s=1;s<=min(a,m);s++)derv[s][a]=s*ub(s-1,a-1)+(a>s?(a-s)*ub(s,a-1):0);
 for(int chart=0;chart<2;chart++)for(int j=0;j<N;j++) {cells.emplace_back();auto&c=cells.back();I q=2*j+1,D=2*N,den=q*q+D*D;Cx z{L*(chart?q*q:D*D)/den,-L*q*D/den},w{L-z.x,-z.y};for(int s=1;s<=m;s++){Cx v{L,0};for(int k=0;k<s;k++)v=v*w;Z vals[20];for(int a=s;a<=r;a++){int err=8*a+(derv[s][a]+2*N-1)/(2*N);for(int k=0;k<K;k++){auto [u,b]=dirs[k];vals[a][k]=u*v.x+b*v.y-(abs(u)+abs(b))*err;}v=v*z;}for(int l=s;l<=r;l++){Z mn=vals[l];for(int h=l;h<=r;h++){for(int k=0;k<K;k++)mn[k]=min(mn[k],vals[h][k]);c.at(s,l,h)=mn;}}}}
}
vector<vector<int>> reps[32];vector<vector<int>> cliques;vector<int> gperm[32];vector<int> sm,sz,lo,hi,d;int edgeid[8][8];vector<vector<int>> perms;
void init_graph(){int q=0;for(int i=0;i<m;i++)for(int j=i+1;j<m;j++)edgeid[i][j]=edgeid[j][i]=q++;
 vector<int> p(m);iota(p.begin(),p.end(),0);do{perms.push_back(p);}while(next_permutation(p.begin(),p.end()));
 cliques.resize(1<<q);for(int g=0;g<(1<<q);g++)for(int S=1;S<(1<<m);S++)if(__builtin_popcount((unsigned)S)>1){int mask=0;for(int i=0;i<m;i++)if(S>>i&1)for(int j=i+1;j<m;j++)if(S>>j&1)mask|=1<<edgeid[i][j];if((mask&g)==mask)cliques[g].push_back(S);}
 for(int tie=0;tie<(1<<(m-1));tie++){vector<int>b(m);for(int i=1;i<m;i++)b[i]=b[i-1]+(!(tie>>(i-1)&1));vector<vector<int>> aut;for(auto&p:perms){bool ok=true;for(int i=0;i<m;i++)ok&=b[i]==b[p[i]];if(ok)aut.push_back(p);}for(int g=0;g<(1<<q);g++){bool ok=true;for(auto&p:aut){int h=0;for(int i=0;i<m;i++)for(int j=i+1;j<m;j++)if(g>>edgeid[i][j]&1)h|=1<<edgeid[p[i]][p[j]];if(h<g){ok=false;break;}}if(ok)gperm[tie].push_back(g);}}
}
I tuples=0,rcells=0,ocells=0,gcells=0,keys=0;map<vector<int>,vector<int>> results;
void process(){int sum=accumulate(d.begin(),d.end(),0);if(sum<r||r*(r-1)/2+m*r-sum>17*16/2-16)return;++tuples;int tie=0;for(int i=1;i<m;i++)if(d[i]==d[i-1])tie|=1<<(i-1);
 for(int S=1;S<(1<<m);S++){int j=__builtin_ctz((unsigned)S),T=S&(S-1),s=sz[S];sm[S]=sm[T]+d[j];hi[S]=min(r,sm[S]);lo[S]=max({s,d[31-__builtin_clz((unsigned)S)],r-(sum-sm[S])});if(s==1){lo[S]=hi[S]=d[j];}if(lo[S]>hi[S])return;}
 for(int c=0;c<(int)cells.size();c++){auto&cell=cells[c];Z b{};for(int k=0;k<K;k++)b[k]=dirs[k].first*L;for(int j=0;j<m;j++){auto&v=cell.at(1,d[j],d[j]);for(int k=0;k<K;k++)b[k]+=v[k];}int low=b[0];for(int S=1;S<(1<<m);S++)if(sz[S]>1)low+=min(0,cell.at(sz[S],lo[S],hi[S])[0]);if(low>0)continue;rcells++;
 Z all=b;for(int S=1;S<(1<<m);S++)if(sz[S]>1){auto&v=cell.at(sz[S],lo[S],hi[S]);for(int k=0;k<K;k++)all[k]+=min(0,v[k]);}if(*max_element(all.begin(),all.end())>0)continue;ocells++;
 for(int g:gperm[tie]){Z t=b;for(int S:cliques[g]){auto&v=cell.at(sz[S],lo[S],hi[S]);for(int k=0;k<K;k++)t[k]+=v[k];}if(*max_element(t.begin(),t.end())>0)continue;int outsideEdges=__builtin_popcount((unsigned)g);if(r*(r-1)/2+m*r-sum+outsideEdges>17*16/2-16)continue;gcells++;vector<int> key=d;key.push_back(g);results[key].push_back(c);}
 }
}
void rec(int i,int minv){if(i==m){process();return;}for(int a=minv;a<=r;a++){d[i]=a;rec(i+1,a);}}
int filter_main(int argc,char**argv){if(argc>1)m=atoi(argv[1]),r=17-m;if(argc>2)N=atoi(argv[2]);assert(m<=6);sm.resize(1<<m);sz.resize(1<<m);lo.resize(1<<m);hi.resize(1<<m);d.resize(m);for(int S=1;S<(1<<m);S++)sz[S]=__builtin_popcount((unsigned)S);init();init_graph();rec(0,1);cerr<<"m="<<m<<" r="<<r<<" tuples="<<tuples<<" realcells="<<rcells<<" optcells="<<ocells<<" graphcells="<<gcells<<" keys="<<results.size()<<"\n";for(auto&[key,v]:results){for(int x:key)cout<<x<<' ';cout<<v.size();for(int x:v)cout<<' '<<x;cout<<'\n';}return 0;}
struct Counts{I keys=0,nodes[8]{},survive[8]{},leaves=0,modpass=0,exact=0,irr=0,connected=0;};Counts cnt;
int binom[20][20];unsigned par2[20][20];
int gcd2(int a,int b){while(b){int t=a;while(t&&31-__builtin_clz((unsigned)t)>=31-__builtin_clz((unsigned)b))t^=b<<((31-__builtin_clz((unsigned)t))-(31-__builtin_clz((unsigned)b)));a=b;b=t;}return a;}
constexpr int PRIME=131071;
int invp[PRIME];int modgcd(vector<int>a,vector<int>b){while(!b.empty()){int bi=invp[b.back()];while(a.size()>=b.size()){int f=(I)a.back()*bi%PRIME,sh=a.size()-b.size();for(int i=0;i<(int)b.size();i++){a[sh+i]=(a[sh+i]-(I)f*b[i])%PRIME;if(a[sh+i]<0)a[sh+i]+=PRIME;}while(!a.empty()&&!a.back())a.pop_back();}swap(a,b);}return a.size()-1;}
B absb(B a){return a<0?-a:a;}B gcdb(B a,B b){a=absb(a);b=absb(b);while(b!=0){B t=a%b;a=b;b=t;}return a;}
void primitive(vector<B>&a){while(!a.empty()&&a.back()==0)a.pop_back();B g=0;for(auto&x:a)g=gcdb(g,x);if(g!=0)for(auto&x:a)x/=g;}
vector<B> exactgcd(vector<int>a,vector<int>b){vector<B>A(a.begin(),a.end()),C(b.begin(),b.end());while(!C.empty()){while(A.size()>=C.size()){B c=C.back(),f=A.back();int sh=A.size()-C.size();for(auto&x:A)x*=c;for(int i=0;i<(int)C.size();i++)A[sh+i]-=f*C[i];primitive(A);}swap(A,C);}primitive(A);return A;}
struct Work{vector<int> d,cls,active;int g,all;int row[8]{},uni[128]{},sum[128]{},maxd[128]{},ss[128]{},ll[128]{},hh[128]{};int order[8];vector<int> choices[8];
 Work(vector<int> a,int G,vector<int> cells0):d(a),g(G),active(cells0){all=(1<<m)-1;cls=cliques[g];for(int j=0;j<m;j++)cls.push_back(1<<j);for(int S=1;S<=all;S++){int j=__builtin_ctz((unsigned)S),T=S&(S-1);sum[S]=sum[T]+d[j];maxd[S]=max(maxd[T],d[j]);ss[S]=ss[T]+1;}iota(order,order+m,0);sort(order,order+m,[&](int a,int b){int x=0,y=0;for(int S:cls){x+=((S>>a)&1)*(ss[S]>1);y+=((S>>b)&1)*(ss[S]>1);}return make_pair(x,-abs(d[a]-r/2))>make_pair(y,-abs(d[b]-r/2));});}
 bool rootleaf(){++cnt.leaves;unsigned bits=par2[0][0];int aa[64],ssv[64],np=0;for(int S:cls){int a=__builtin_popcount((unsigned)uni[S]),s=ss[S];if(a<s)return false;aa[np]=a;ssv[np++]=s;bits^=par2[s][a];}int A=0,Bb=0;for(int k=0;k<=r;k++){if(k&1)Bb|=((bits>>k)&1)<<(k/2);else A|=((bits>>k)&1)<<(k/2);}if(((bits>>r)|(bits>>(r-1)))&1)if(gcd2(A,Bb)==1)return false;
 int P[20]{};for(int k=0;k<=r;k++)P[k]=binom[r][k];for(int i=0;i<np;i++){int a=aa[i],s=ssv[i];for(int j=0;j<=r-a;j++)P[s+j]+=binom[r-a][j];}vector<int>E,O;for(int k=0;k<=r;k++)(k&1?O:E).push_back(P[k]);
 // Removing common y+1 factors cannot remove a nonrational imaginary root.
 auto evalminus=[](const vector<int>&v){int z=0;for(int i=(int)v.size()-1;i>=0;i--)z=v[i]-z;return z;};
 auto divminus=[](vector<int>&v){for(int i=(int)v.size()-1;i>=1;i--)v[i-1]-=v[i];assert(v[0]==0);v.erase(v.begin());};
 while(E.size()>1&&O.size()>1&&evalminus(E)==0&&evalminus(O)==0){divminus(E);divminus(O);}if(E.size()<=1||O.size()<=1)return false;
 auto Em=E,Om=O;for(auto&v:Em)v=(v%PRIME+PRIME)%PRIME;for(auto&v:Om)v=(v%PRIME+PRIME)%PRIME;if(modgcd(Em,Om)==0)return false;++cnt.modpass;auto G=exactgcd(E,O);if(G.size()<=1)return false;++cnt.exact;
 // Strip all rational squared imaginary roots (linear 1+h*y, h a positive perfect square).
 // Constant term of primitive gcd is +-1; any such factor has h dividing its leading coefficient.
 if(G[0]<0)for(auto&x:G)x=-x;assert(G[0]==1);for(int a=1;B(a)*a<=absb(G.back());a++){int h=a*a;while(G.size()>1&&G.back()%h==0){vector<B>Q(G.size()-1);Q[0]=G[0];for(int j=1;j<(int)Q.size();j++)Q[j]=G[j]-h*Q[j-1];if(G.back()!=h*Q.back())break;G=Q;}}
 if(G.size()>1){++cnt.irr;cout<<"UNRESOLVED r="<<r<<" g="<<g<<" rows=";for(int j=0;j<m;j++)cout<<row[j]<<',';cout<<" poly=";for(int k=0;k<=r;k++)cout<<P[k]<<',';cout<<" gcd=";for(auto&x:G)cout<<x<<',';cout<<endl;}
 return false;
 }
 bool check(int A,const vector<int>&cs,vector<int>&nc){for(int S:cls){int U=S&A,other=A&~S,unk=S&~A,unknownoutside=all&~(A|S);int u=__builtin_popcount((unsigned)uni[U]),v=__builtin_popcount((unsigned)uni[other]);int l=max({ss[S],u,maxd[unk],r-v-sum[unknownoutside]}),h=min(r,u+sum[unk]);if(l>h)return false;ll[S]=l;hh[S]=h;}
 for(int c:cs){auto&cell=cells[c];Z b{};for(int k=0;k<K;k++)b[k]=dirs[k].first*L;for(int S:cls){auto&z=cell.at(ss[S],ll[S],hh[S]);for(int k=0;k<K;k++)b[k]+=z[k];}if(*max_element(b.begin(),b.end())<=0)nc.push_back(c);}return !nc.empty();}
 void dfs(int depth,int A,const vector<pair<int,int>>&groups,const vector<int>&cs){++cnt.nodes[depth];if(depth==m){if(uni[all]!=(1<<r)-1)return;++cnt.connected;rootleaf();return;}int j=order[depth];
 if(depth+1==m){
  // All remaining distinctions between columns are only through the
  // union sizes of cliques containing j, plus coverage of the whole core.
  vector<int> last;for(int S:cls)if(S>>j&1)last.push_back(S);
  struct Block{int cap=0;vector<pair<int,int>> pieces;};map<unsigned,Block> M;
  int force=0,base=0;
  for(auto [st,k]:groups){if(!(uni[A]>>st&1)){force+=k;base|=((1<<k)-1)<<st;continue;}unsigned sig=0;for(int i=0;i<(int)last.size();i++)if(!(uni[last[i]^(1<<j)]>>st&1))sig|=1u<<i;auto&b=M[sig];b.cap+=k;b.pieces.push_back({st,k});}
  if(force>d[j])return;vector<Block> B;for(auto&[sig,b]:M)B.push_back(move(b));vector<int> cap(B.size()+1);for(int i=(int)B.size()-1;i>=0;i--)cap[i]=cap[i+1]+B[i].cap;
  function<void(int,int,int)> fin=[&](int i,int rem,int mask){if(i==(int)B.size()){if(rem)return;row[j]=mask;uni[all]=uni[A]|mask;assert(uni[all]==(1<<r)-1);for(int S:last){uni[S]=uni[S^(1<<j)]|mask;if(__builtin_popcount((unsigned)uni[S])<ss[S])return;}++cnt.survive[depth];++cnt.nodes[m];++cnt.connected;rootleaf();return;}auto&b=B[i];for(int x=max(0,rem-cap[i+1]);x<=min(rem,b.cap);x++){int u=x,add=0;for(auto [st,k]:b.pieces){int z=min(k,u);add|=((1<<z)-1)<<st;u-=z;if(!u)break;}assert(!u);fin(i+1,rem-x,mask|add);}};
  fin(0,d[j]-force,base);return;
 }
 vector<pair<int,int>> ng;vector<int>nc;function<void(int,int,int)> alloc=[&](int i,int rem,int mask){if(i==(int)groups.size()){if(rem)return;row[j]=mask;int AA=A|(1<<j);for(int S=A;;S=(S-1)&A){uni[S|(1<<j)]=uni[S]|mask;if(!S)break;}++cnt.survive[depth];if(depth+1==m){if(uni[all]!=(1<<r)-1)return; // leaf root gcd; no need to test interval
 for(int S:cls)if(__builtin_popcount((unsigned)uni[S])<ss[S])return;dfs(depth+1,AA,ng,cs);return;}
 nc.clear();if(check(AA,cs,nc)){vector<int>cc=nc;dfs(depth+1,AA,ng,cc);}return;}
 auto [start,k]=groups[i];int left=r-start-k; // groups ordered contiguous and cover all positions
 for(int x=max(0,rem-left);x<=min(k,rem);x++){int old=ng.size();if(x)ng.push_back({start,x});if(k-x)ng.push_back({start+x,k-x});alloc(i+1,rem-x,mask|(((1<<x)-1)<<start));ng.resize(old);}};
 alloc(0,d[j],0);
 }
};
int main(int argc,char**argv){if(argc>1&&string(argv[1])=="filter")return filter_main(argc-1,argv+1);m=atoi(argv[1]);r=17-m;N=atoi(argv[2]);string file=argv[3];int st=argc>4?atoi(argv[4]):0,en=argc>5?atoi(argv[5]):INT_MAX,stride=argc>6?atoi(argv[6]):1;assert(m<=6);for(int i=0;i<20;i++){binom[i][0]=binom[i][i]=1;for(int j=1;j<i;j++)binom[i][j]=binom[i-1][j-1]+binom[i-1][j];}for(int s=0;s<=m;s++)for(int a=s;a<=r;a++)for(int j=0;j<=r-a;j++)if(binom[r-a][j]&1)par2[s][a]|=1u<<(s+j);invp[1]=1;for(int a=2;a<PRIME;a++)invp[a]=PRIME-(I)(PRIME/a)*invp[PRIME%a]%PRIME;init();init_graph();ifstream f(file);assert(f);string line;int idx=0;while(getline(f,line)){int k=idx++;if(k<st||k>=en||(k-st)%stride)continue;istringstream in(line);vector<int>a(m);int G,c;for(int&x:a)in>>x;in>>G>>c;vector<int>cs(c);for(int&x:cs)in>>x;Work w(a,G,cs);++cnt.keys;w.dfs(0,0,{{0,r}},cs);if(cnt.keys%100==0)cerr<<"progress "<<k<<" keys="<<cnt.keys<<" leaves="<<cnt.leaves<<" mod="<<cnt.modpass<<" exact="<<cnt.exact<<" unresolved="<<cnt.irr<<endl;}
 cerr<<"DONE m="<<m<<" keys="<<cnt.keys<<" leaves="<<cnt.leaves<<" mod="<<cnt.modpass<<" exact="<<cnt.exact<<" unresolved="<<cnt.irr<<" nodes=";for(int j=0;j<=m;j++)cerr<<cnt.nodes[j]<<',';cerr<<" trials=";for(int j=0;j<m;j++)cerr<<cnt.survive[j]<<',';cerr<<endl;}
