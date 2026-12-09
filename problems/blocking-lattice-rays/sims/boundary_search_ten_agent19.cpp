#include <algorithm>
#include <array>
#include <bit>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <tuple>
#include <vector>
using namespace std; using U=__uint128_t; using Word=uint64_t;
int pc(Word x){return std::popcount(x);} int pc(U x){return std::popcount(Word(x))+std::popcount(Word(x>>64));}
int bitword(Word x){return countr_zero(x);}
const int W=44, MAXN=128; int NW=W; bool unoriented=false,relax=false,reversepat=false; int strategy=0, rootbegin=0, rootend=1000000000, rootdepth=0; bool reportroot=false; bool rootsym=false; int subbegin=0,subend=1000000000; bool subsplit=false; vector<int> stabilizer; vector<array<int,8>> segtrans;
struct Bits{array<Word,W>a{};void set(int i){a[i/64]|=1ull<<(i%64);} void rem(int i){a[i/64]&=~(1ull<<(i%64));} bool any()const{for(Word x:a)if(x)return true;return false;} int count()const{int r=0;for(Word x:a)r+=pc(x);return r;} Bits operator&(const Bits&b)const{Bits r;for(int i=0;i<NW;i++)r.a[i]=a[i]&b.a[i];return r;} Bits operator|(const Bits&b)const{Bits r;for(int i=0;i<NW;i++)r.a[i]=a[i]|b.a[i];return r;} void minus(const Bits&b){for(int i=0;i<NW;i++)a[i]&=~b.a[i];} bool intersects(const Bits&b)const{for(int i=0;i<NW;i++)if(a[i]&b.a[i])return true;return false;}};
struct Seg{int i,j,d,g;U ends,mid;};
struct Arc{int i,j,d;U mid;};
vector<Seg>E;vector<Arc>A;vector<Bits>conflict,bydir;array<Bits,MAXN>byend,bymid;vector<pair<int,int>>dirs,adir;vector<int> out[128],in[128];int n,N,B;U ALL,BOUND;Bits interiorActive;long long nodes=0,leaves=0,shortnodes=0,pruneCap=0,pruneL=0,pruneOrient=0;vector<int> chosen,sol;int beginpat,endpat;double limit;bool timed=false;chrono::steady_clock::time_point start;
struct Dirs{array<Word,4>a{};bool has(int d)const{return a[d/64]>>(d%64)&1;}void set(int d){a[d/64]|=1ull<<(d%64);}};
int bit(U u){Word lo=Word(u);return lo?countr_zero(lo):64+countr_zero(Word(u>>64));}int id(vector<pair<int,int>>&v,pair<int,int>p){auto it=find(v.begin(),v.end(),p);if(it==v.end()){v.push_back(p);return v.size()-1;}return it-v.begin();}
vector<int> aForward,aReverse;
bool complete(U L,U outmask,U inmask,Dirs ds){++shortnodes;U openout=L&~outmask,openin=L&~inmask;if(!(openout|openin))return true;vector<int>best,cur;for(int side=0;side<2;side++)for(U s=side?openin:openout;s;s&=s-1){int v=bit(s);cur.clear();for(int k:side?in[v]:out[v]){auto e=A[k];U x=U(1)<<e.i,y=U(1)<<e.j;if((x&L)&&(y&L)&&!(x&outmask)&&!(y&inmask)&&!(e.mid&L)&&!ds.has(e.d))cur.push_back(k);}if(cur.empty())return false;if(best.empty()||cur.size()<best.size())best=cur;}for(int k:best){auto e=A[k];auto t=ds;t.set(e.d);sol.push_back(k);if(complete(L,outmask|(U(1)<<e.i),inmask|(U(1)<<e.j),t))return true;sol.pop_back();}return false;}
bool orient(int k,U L,U outmask,U inmask,Dirs ds){if(k==(int)chosen.size())return complete(L,outmask,inmask,ds);int e=chosen[k];for(int j:{aForward[e],aReverse[e]}){auto a=A[j];U x=U(1)<<a.i,y=U(1)<<a.j;if(!(x&outmask)&&!(y&inmask)&&!ds.has(a.d)){auto t=ds;t.set(a.d);sol.push_back(j);if(orient(k+1,L,outmask|x,inmask|y,t))return true;sol.pop_back();}}return false;}
// Check parity constraints from repeated projective slope and degree-two vertices.
bool orientationPossible(){int m=chosen.size();int parent[128],xr[128]{};iota(parent,parent+m,0);auto findp=[&](int a){int p=0;while(parent[a]!=a){p^=xr[a];a=parent[a];}return pair(a,p);};auto join=[&](int i,int j,int z){auto [a,x]=findp(i);auto[b,y]=findp(j);if(a==b)return (x^y)==z;parent[a]=b;xr[a]=x^y^z;return true;};for(int i=0;i<m;i++)for(int j=0;j<i;j++){auto a=E[chosen[i]],b=E[chosen[j]];if(a.d==b.d&&!join(i,j,1))return false;U s=a.ends&b.ends;if(s){int v=bit(s);if(!join(i,j,1^(a.i==v)^(b.i==v)))return false;}}return true;}
struct State{U L=0,M=0,deg1=0,deg2=0;uint64_t d1=0,d2=0;Bits act;};
void force(State& s,U mask){mask&=~s.L;for(U q=mask;q;q&=q-1)s.act.minus(bymid[bit(q)]);s.L|=mask;}
void select(State&s,int e){auto a=E[e];s.act.minus(conflict[e]);U new2=a.ends&s.deg1;s.deg2|=new2;s.deg1|=a.ends;for(U t=new2;t;t&=t-1)s.act.minus(byend[bit(t)]);if(unoriented||(s.d1>>a.d&1)){s.d2|=1ull<<a.d;s.act.minus(bydir[a.d]);}else s.d1|=1ull<<a.d;s.L|=a.ends;s.M|=a.mid;}
// active masks only for segments that can provide new coverage; completion may use any legal arc.
bool dfs(State s,int depth=0){++nodes;if((nodes&4095)==0&&limit>0&&chrono::duration<double>(chrono::steady_clock::now()-start).count()>limit){timed=true;return false;}
 int m=chosen.size();if(pc(s.L)>B||m>B){++pruneL;return false;}if(s.L&s.M)abort();
 // Propagate forced lights and lamp-budget restrictions.
 for(;;){int left=B-pc(s.L);if(left<0){++pruneL;return false;}if(left<=1){for(int j=0;j<NW;j++){Word q=s.act.a[j];while(q){int e=j*64+bit(q);q&=q-1;if(pc(E[e].ends&~s.L)>left)s.act.rem(e);}}}
  U unknown=ALL&~(s.L|s.M),forced=0;for(U q=unknown;q;q&=q-1){int v=bit(q);if(!s.act.intersects(bymid[v]))forced|=U(1)<<v;}
  if(!forced)break;force(s,forced);
 }
 int lights=pc(s.L),left=B-lights,need=N-B-pc(s.M);if(left<0){++pruneL;return false;}U unknown=ALL&~(s.L|s.M);
 if(!unknown){++leaves;if(lights>B)return false;return relax||orient(0,s.L,0,0,{});}
 if(m==B){if(need>0)return false;force(s,unknown);if(pc(s.L)<=B){++leaves;return relax||orient(0,s.L,0,0,{});}return false;}
 // Bound total possible new interiors using slope capacity and available arc count.
 // lambda bounds use incidence budget 2*left at future lamps.
 int maxima[3][64][2]{};U possible=0;int inc[128]{};int dcnt[64]{};
 for(int j=0;j<NW;j++)for(Word q=s.act.a[j];q;q&=q-1){int e=j*64+bit(q);auto a=E[e];int c=pc(a.mid&unknown);if(!c)continue;++dcnt[a.d];possible|=a.mid&unknown;int v=pc(a.ends&~s.L);for(int l=0;l<3;l++){int val=c-l*v;if(val>maxima[l][a.d][0]){maxima[l][a.d][1]=maxima[l][a.d][0];maxima[l][a.d][0]=val;}else if(val>maxima[l][a.d][1])maxima[l][a.d][1]=val;}
  for(U t=a.ends&s.L;t;t&=t-1)++inc[bit(t)];
 }
 if(pc(possible)<need){++pruneCap;return false;}
 int deficits=0;for(U q=s.L;q;q&=q-1){int v=bit(q),deg=((s.deg1>>v)&1)+((s.deg2>>v)&1);deficits+=max(0,2-deg-inc[v]);}int maxedges=B-m-(deficits+1)/2;
 if(maxedges<0){++pruneCap;return false;}
 for(int l=0;l<3;l++){int hist[12]{};for(int d=0;d<(int)dirs.size();d++){if(s.d2>>d&1)continue;hist[maxima[l][d][0]]++;if(!unoriented&&!(s.d1>>d&1))hist[maxima[l][d][1]]++;}int r=maxedges,cap=2*l*left;for(int v=n-2;v>0;v--){int k=min(r,hist[v]);cap+=k*v;r-=k;}if(cap<need){++pruneCap;return false;}}
 // If enough coverage has been reached, try making every other point a lamp (may fail orientation).
 if(need<=0&&pc(s.L|unknown)<=B){++leaves;if(relax||orient(0,s.L|unknown,0,0,{}))return true;}
 // A slope branch is also exhaustive: choose the earliest useful physical segment of this slope, or none.
 if(strategy){
  int bd=-1; double score=0;for(int d=0;d<(int)dirs.size();d++){int c=maxima[0][d][0];if(!c||!dcnt[d])continue;
   if(c<(strategy==1?3:strategy==2?2:1))continue;
   double z=double(c*c*c)/(dcnt[d]+1);if(z>score){score=z;bd=d;}}
  if(bd>=0){vector<tuple<int,int,int>> cand;Bits opts=s.act&bydir[bd];for(int j=0;j<NW;j++)for(Word q=opts.a[j];q;q&=q-1){int e=j*64+bit(q);int c=pc(E[e].mid&unknown);if(c)cand.emplace_back(-c,pc(E[e].ends&~s.L),e);}
   sort(cand.begin(),cand.end());if((depth==0||(depth==1&&subsplit))&&rootsym&&unoriented){vector<tuple<int,int,int>> canon;for(auto [c,v,e]:cand){bool ok=true;for(int k:stabilizer){if(depth==1&&segtrans[chosen.back()][k]!=chosen.back())continue;int f=segtrans[e][k];if(E[f].d==bd&&f<e){ok=false;break;}}if(ok)canon.emplace_back(c,v,e);}cand.swap(canon);}if(depth==0&&reportroot)cerr<<"ROOT_BRANCHES "<<cand.size()+1<<" slope "<<bd<<"\n";if(depth==1&&subsplit)cerr<<"SUB_BRANCHES "<<cand.size()+1<<" slope "<<bd<<"\n";
   int index=0;bool rootTimed=false;bool split=(depth==0||(depth==1&&subsplit));int first=depth==0?rootbegin:subbegin,last=depth==0?rootend:subend;for(auto [c,v,e]:cand){if(!split||(first<=index&&index<last)){long long oldnodes=nodes,oldleaves=leaves;if(split){start=chrono::steady_clock::now();timed=false;}State t=s;select(t,e);chosen.push_back(e);if(relax||orientationPossible()){if(dfs(t,depth+1))return true;}else ++pruneOrient;chosen.pop_back();if(split){cout<<(depth==0?"ROOT_CHILD ":"SUB_CHILD ")<<index<<" "<<(timed?"TIMEOUT":"NO")<<" nodes="<<nodes-oldnodes<<" leaves="<<leaves-oldleaves<<endl;rootTimed|=timed;}else if(timed)return false;}s.act.rem(e);++index;}s.act.minus(bydir[bd]);if(!split)return dfs(s,depth+1);if(first<=index&&index<last){long long oldnodes=nodes,oldleaves=leaves;start=chrono::steady_clock::now();timed=false;if(dfs(s,depth+1))return true;cout<<(depth==0?"ROOT_CHILD ":"SUB_CHILD ")<<index<<" "<<(timed?"TIMEOUT":"NO")<<" nodes="<<nodes-oldnodes<<" leaves="<<leaves-oldleaves<<endl;rootTimed|=timed;}timed=rootTimed;return false;
  }
 }
 if((depth==0&&reportroot)||(depth==1&&subsplit))abort();
 // Branch on point with fewest remaining covering segments. Forbid earlier choices in each later branch.
 int best=-1,bc=9999;Bits opts;for(U q=unknown;q;q&=q-1){int v=bit(q);Bits x=s.act&bymid[v];int cnt=x.count();if(cnt<bc){bc=cnt;best=v;opts=x;if(bc==1)break;}}
 if(best<0)abort();vector<tuple<int,int,int>> cand;for(int j=0;j<NW;j++)for(Word q=opts.a[j];q;q&=q-1){int e=j*64+bit(q);cand.emplace_back(-pc(E[e].mid&unknown),pc(E[e].ends&~s.L),e);}sort(cand.begin(),cand.end());
 for(auto [c,v,e]:cand){State t=s;select(t,e);chosen.push_back(e);if(relax||orientationPossible()){if(dfs(t,depth+1))return true;}else ++pruneOrient;chosen.pop_back();if(timed)return false;s.act.rem(e);}
 if(left>0){force(s,U(1)<<best);if(dfs(s,depth+1))return true;}
 return false;
}
struct Pat{vector<int> edges;U mid;};vector<Pat> H,V;int lookup[128][128],trans[8][128];
vector<Pat> patterns(int d){vector<int> es;for(int k=0;k<(int)E.size();k++)if(E[k].d==d&&(E[k].mid&BOUND))es.push_back(k);vector<Pat> p{{{},0}};for(int i=0;i<(int)es.size();i++){int e=es[i];p.push_back({{e},E[e].mid});for(int j=i+1;!unoriented&&j<(int)es.size();j++){int f=es[j];if((E[e].ends&E[f].mid)||(E[f].ends&E[e].mid))continue;p.push_back({{e,f},E[e].mid|E[f].mid});}}return p;}
bool canonical(vector<int> e){sort(e.begin(),e.end());for(int k=1;k<8;k++){vector<int> v;for(int i:e){int a=trans[k][E[i].i],b=trans[k][E[i].j];if(a>b)swap(a,b);v.push_back(lookup[a][b]);}sort(v.begin(),v.end());if(v<e)return false;}return true;}
int main(int argc,char**argv){n=atoi(argv[1]);B=atoi(argv[2]);unoriented=argc>6&&string(argv[6])=="U";relax=argc>7&&string(argv[7])=="R";reversepat=argc>8&&string(argv[8])=="REV";strategy=argc>9?atoi(argv[9]):0;reportroot=argc>10;rootbegin=argc>10?atoi(argv[10]):0;rootend=argc>11?atoi(argv[11]):1000000000;rootsym=argc>12&&string(argv[12])=="SYM";subsplit=argc>13;subbegin=argc>13?atoi(argv[13]):0;subend=argc>14?atoi(argv[14]):1000000000;beginpat=argc>3?atoi(argv[3]):0;endpat=argc>4?atoi(argv[4]):1000000000;limit=argc>5?atof(argv[5]):0;N=n*n;if(n<2||n>11||B<0||B>N)return 2;ALL=(U(1)<<N)-1;for(int i=0;i<N;i++){int x=i/n,y=i%n;if(x==0||x==n-1||y==0||y==n-1)BOUND|=U(1)<<i;for(int k=0;k<8;k++){int a=x,b=y;if(k&1)swap(a,b);if(k&2)a=n-1-a;if(k&4)b=n-1-b;trans[k][i]=a*n+b;}}
 int arcid[128][128];for(int i=0;i<N;i++)for(int j=0;j<N;j++)if(i!=j){int x=i/n,y=i%n,dx=j/n-x,dy=j%n-y,g=gcd(dx,dy),d=id(adir,unoriented&&(dx<0||(dx==0&&dy<0))?pair<int,int>{-dx/g,-dy/g}:pair<int,int>{dx/g,dy/g});U M=0;for(int k=1;k<g;k++)M|=U(1)<<((x+k*dx/g)*n+y+k*dy/g);int e=A.size();A.push_back({i,j,d,M});out[i].push_back(e);in[j].push_back(e);arcid[i][j]=e;}
 for(int i=0;i<N;i++)for(int j=i+1;j<N;j++){int x=i/n,y=i%n,dx=j/n-x,dy=j%n-y,g=gcd(dx,dy);if(g<2)continue;int d=id(dirs,{dx/g,dy/g});U M=A[arcid[i][j]].mid;int e=E.size();E.push_back({i,j,d,g,(U(1)<<i)|(U(1)<<j),M});lookup[i][j]=e;aForward.push_back(arcid[i][j]);aReverse.push_back(arcid[j][i]);byend[i].set(e);byend[j].set(e);for(U q=M;q;q&=q-1)bymid[bit(q)].set(e);if(!(M&BOUND))interiorActive.set(e);}
 NW=(E.size()+63)/64;if(E.size()>64*W||dirs.size()>64||adir.size()>256)abort();conflict.resize(E.size());bydir.resize(dirs.size());for(int i=0;i<(int)E.size();i++){auto a=E[i];bydir[a.d].set(i);conflict[i].set(i);for(U q=a.mid;q;q&=q-1)conflict[i]=conflict[i]|byend[bit(q)];for(U q=a.ends;q;q&=q-1)conflict[i]=conflict[i]|bymid[bit(q)];}
 segtrans.resize(E.size());for(int e=0;e<(int)E.size();e++)for(int k=0;k<8;k++){int a=trans[k][E[e].i],b=trans[k][E[e].j];if(a>b)swap(a,b);segtrans[e][k]=lookup[a][b];}
 H=patterns(id(dirs,{0,1}));V=patterns(id(dirs,{1,0}));vector<Pat> P;for(auto h:H)for(auto v:V){U M=h.mid|v.mid;if(pc(BOUND&~M)>B)continue;vector<int> e=h.edges;e.insert(e.end(),v.edges.begin(),v.edges.end());if(!canonical(e))continue;P.push_back({e,M});}sort(P.begin(),P.end(),[](auto&a,auto&b){int ca=pc(a.mid),cb=pc(b.mid);return ca!=cb?(reversepat?ca>cb:ca<cb):a.edges<b.edges;});cerr<<"patterns "<<P.size()<<" long segments "<<E.size()<<" directions "<<dirs.size()<<" start "<<beginpat<<" end "<<endpat<<"\n";
 start=chrono::steady_clock::now();for(int t=beginpat;t<min(endpat,(int)P.size());t++){start=chrono::steady_clock::now();timed=false;long long prevnodes=nodes,prevleaves=leaves;stabilizer.clear();if(rootsym){auto e=P[t].edges;sort(e.begin(),e.end());for(int k=0;k<8;k++){vector<int> f;for(int i:e)f.push_back(segtrans[i][k]);sort(f.begin(),f.end());if(e==f)stabilizer.push_back(k);}}State s;s.act=interiorActive;s.M=0;s.L=BOUND&~P[t].mid;for(int e:P[t].edges){select(s,e);chosen.push_back(e);}for(U q=s.L;q;q&=q-1)s.act.minus(bymid[bit(q)]);if((relax||orientationPossible())&&dfs(s)){cout<<(relax?"YES_RELAXATION n=":"YES n=")<<n<<" B="<<B<<" pattern="<<t<<" nodes="<<nodes<<" leaves="<<leaves<<" short="<<shortnodes<<"\n";for(int k:sol){auto a=A[k];cout<<a.i/n<<","<<a.i%n<<" -> "<<a.j/n<<","<<a.j%n<<"\n";}return 0;}chosen.clear();cout<<"PATTERN "<<t<<" "<<(timed?"TIMEOUT":"NO")<<" nodes="<<nodes-prevnodes<<" leaves="<<leaves-prevleaves<<endl;}
 cout<<"END range "<<beginpat<<" "<<min(endpat,(int)P.size())<<" nodes="<<nodes<<" leaves="<<leaves<<" short="<<shortnodes<<" cap="<<pruneCap<<" lamps="<<pruneL<<" orient="<<pruneOrient<<" sec="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";
}
