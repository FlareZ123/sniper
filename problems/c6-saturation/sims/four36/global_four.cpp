#include <bits/stdc++.h>
using namespace std;using U=__uint128_t;const int NMAX=96;
U bit(int x){assert(x>=0&&x<NMAX);return U(1)<<x;}
int first(U q){assert(q);uint64_t low=(uint64_t)q;return low?__builtin_ctzll(low):64+__builtin_ctzll((uint64_t)(q>>64));}
int pop(U q){return __builtin_popcountll((uint64_t)q)+__builtin_popcountll((uint64_t)(q>>64));}
struct Graph{int n=0;U a[NMAX]={};int add(){assert(n<NMAX);return n++;}void edge(int x,int y){assert(x!=y);a[x]|=bit(y);a[y]|=bit(x);}bool has(int x,int y)const{return (a[x]&bit(y))!=0;}bool path(int x,int y,int d,U seen=0)const{if(!d)return x==y;if(x==y)return false;if(d==1)return has(x,y);seen|=bit(x);U q=a[x]&~seen&~bit(y);while(q){int v=first(q);q&=q-1;if(path(v,y,d-1,seen))return true;}return false;}bool c6()const{for(int i=0;i<n;i++){U q=a[i]&(~U(0)<<(i+1));while(q){int j=first(q);q&=q-1;if(path(i,j,5))return true;}}return false;}pair<int,int> rank()const{int es=0,cc=0;U un=(U(1)<<n)-1;for(int i=0;i<n;i++)es+=pop(a[i]);while(un){cc++;U q=un&-un;un^=q;while(q){int v=first(q);q&=q-1;U z=a[v]&un;un^=z;q|=z;}}return {es/2-n+cc,cc};}};
struct Shape{int b,c,r;vector<pair<int,int>>edges;};vector<Shape> shapes;
struct Piece{int sid,e,b,c,r,k,m,h,l,cm,hue,fr,lr,p;vector<pair<int,int>>ports;vector<int>deg,mLow,mMulti,mCount;vector<U>near,longer;};vector<Piece> types[5];
struct State{Graph g;vector<int>marks,far,bs;int typ[NMAX]={},ce[NMAX]={}; // 0 B,1 C,2 far leaf,3/4 marks
 bool charged[NMAX]={},low[NMAX]={},multi[NMAX]={};int pc[NMAX]={};vector<U>near,longer;vector<vector<int>>zeroCharges;};
long long combs=0,attempt=0,matches=0,finals=0,corepass=0,linktests=0,rankpass=0,c6pass=0,leafpass=0,optpass=0,choicecalls=0,survivors=0;vector<int>pat;vector<const Piece*>choice;int patid;ofstream survivor;
Graph withhubs(const State&s){Graph g=s.g;int x=g.add(),y=g.add();g.edge(x,y);for(int a:s.marks)g.edge(a,s.typ[a]==3?x:y);return g;}
State addpiece(const State&s,const Piece&p,const vector<int>&mapping,int flip){State t=s;int n=p.b+p.c;vector<int>v(n);for(int i=0;i<n;i++){v[i]=t.g.add();t.typ[v[i]]=i<p.b?0:1;if(i<p.b){t.bs.push_back(v[i]);t.ce[v[i]]=p.e;}}for(auto [u,w]:shapes[p.sid].edges)t.g.edge(v[u],v[w]);vector<int>mm(p.m);for(int j=0;j<p.m;j++){int a=mapping[j];if(a<0){a=t.g.add();t.marks.push_back(a);t.typ[a]=3+((p.hue>>j&1)^flip);}mm[j]=a;t.charged[a]|=p.cm>>j&1;t.low[a]|=p.mLow[j];t.multi[a]|=p.mMulti[j];t.pc[a]+=p.mCount[j];}
 for(auto [u,j]:p.ports)t.g.edge(v[u],mm[j]);
 vector<int>F;for(int i=p.b;i<n;i++)F.push_back(v[i]);for(int i=0;i<p.b;i++)if(p.l>>i&1){int z=t.g.add();t.typ[z]=2;t.g.edge(v[i],z);F.push_back(z);}
 assert(F.size()==p.near.size());for(int i=0;i<(int)F.size();i++){U near=0,lo=0;for(int j=0;j<p.m;j++){if(p.near[i]&bit(j))near|=bit(mm[j]);if(p.longer[i]&bit(j))lo|=bit(mm[j]);}t.far.push_back(F[i]);t.near.push_back(near);t.longer.push_back(lo);}
 if(p.e==0){vector<int>q;for(int j=0;j<p.m;j++)if(p.cm>>j&1)q.push_back(mm[j]);t.zeroCharges.push_back(q);}return t;}
int freshmark(State&t,int hue){int a=t.g.add();t.marks.push_back(a);t.typ[a]=hue;return a;}
int lowReq(const State&s){int q=0;for(int a:s.marks)if(s.low[a]&&!s.multi[a])q++;return q;}
struct Plan{int m,l,f0,q0;};vector<Plan>plans;
int planMargin(const State&s,int rho,int fa){int best=-999;for(auto p:plans)best=max(best,fa+p.f0-rho-4-max({0,p.q0,lowReq(s)}));return best;}
struct Options{Graph opt;vector<pair<int,int>>edges;U fresh=0;};
Options optimistic(const State&s,const Graph&g){Options o;o.opt=g;int X=s.g.n,Y=X+1;int fresh[2][2];for(int h=0;h<2;h++){for(int j=0;j<2;j++){fresh[h][j]=o.opt.add();o.opt.edge(fresh[h][j],X+h);}o.opt.edge(fresh[h][0],fresh[h][1]);}
 for(int a:s.marks)if(!s.charged[a]){int h=s.typ[a]-3;if(!g.path(a,X+h,4)){o.fresh|=bit(a);for(int j=0;j<2;j++)o.opt.edge(a,fresh[h][j]);}for(int b:s.marks)if(a<b&&!s.charged[b]&&s.typ[a]==s.typ[b]&&!g.has(a,b)&&!g.path(a,b,5)){o.edges.push_back({a,b});o.opt.edge(a,b);}}
 return o;}
bool leafNecessary(const State&s,const Graph&g){for(int z:s.far)if(s.typ[z]==2){int u=first(s.g.a[z]);for(int a:s.marks)if(s.g.has(u,a)&&s.charged[a]&&s.pc[a]<2)return false;}
 for(auto&q:s.zeroCharges){int nb=0;for(int a:q)if(s.pc[a]>=2)nb++;if(nb<2)return false;}
 for(int a:s.marks)if(s.charged[a]){for(int b:s.marks)if(a<b&&s.charged[b]&&s.typ[a]==s.typ[b]&&!g.path(a,b,3))return false;for(int z:s.far)if(!g.path(a,z,4))return false;}
 // Clean B with all bare charged ports needs e>=2 (A59).
 for(int u:s.bs)if(pop(s.g.a[u])-(count_if(s.far.begin(),s.far.end(),[&](int z){return s.typ[z]==2&&s.g.has(u,z);}))>=3 && s.ce[u]<2){bool clean=true;for(int a:s.marks)if(s.g.has(u,a)&&(!s.charged[a]||s.pc[a]>1))clean=false;if(clean)return false;}
 return true;}
bool optNecessary(const State&s,const Graph&g,const Options&o){const Graph&H=o.opt;int X=s.g.n,Y=X+1;
 for(int a:s.marks)if(!s.multi[a]){bool ok=(o.fresh&bit(a))!=0;for(int b:s.marks)if(a!=b&&H.has(a,b))ok=true;if(!ok)return false;}
 for(int z:s.far){if(!H.path(z,X,4)||!H.path(z,Y,4))return false;for(int w:s.far)if(z<w&&!H.has(z,w)&&!H.path(z,w,5))return false;for(int u:s.bs)if(!H.has(u,z)&&!H.path(u,z,5))return false;}
 for(int u:s.bs){if(!H.path(u,Y,2)&&!H.path(u,X,4))return false;if(!H.path(u,X,2)&&!H.path(u,Y,4))return false;}
 for(int a:s.marks)if(s.charged[a]){if(!H.path(a,X+s.typ[a]-3,4))return false;for(int b:s.marks)if(a!=b&&!H.path(a,b,4))return false;for(int u:s.bs)if(!H.path(a,u,4))return false;}
 return true;}
// Q lower bound: marked-edge components and mandatory low leafless marks.
int qcost(const State&s,const Graph&g,U req){U all=0;for(int a:s.marks)all|=bit(a);U un=all;int Q=0;while(un){int a=first(un);U q=bit(a);un^=q;int v=0,m=0,low=0;while(q){int x=first(q);q&=q-1;v++;low+=s.low[x];U nb=g.a[x]&all;m+=pop(nb);U z=nb&un;un^=z;q|=z;}if(m)Q+=m-v+low;else if(s.low[a]&&(req&bit(a)))Q++;}return Q;}
Graph nohub(const State&s,const Graph&g){Graph h=s.g;for(int a:s.marks)for(int b:s.marks)if(a<b&&g.has(a,b)&&!h.has(a,b))h.edge(a,b);return h;}
struct Alt{int a,b;}; // b=-1: fresh neighbor of a
vector<Alt> clauseBest;
// exact clause search with rank/cost and repeated optimistic B/far/leaf sieve.
void solve(const State&s,const Graph&g,U fresh,U required,int q0){choicecalls++;int X=s.g.n,Y=X+1;
 int rho=max(3,nohub(s,g).rank().first),Q=max({0,q0,qcost(s,g,required|fresh)});if(rho+4+Q>(int)s.far.size())return;
 Options o=optimistic(s,g);if(fresh&~o.fresh)return;if(!optNecessary(s,g,o))return;
 vector<Alt> best;bool hasClause=false,dead=false;
 auto offer=[&](vector<Alt> al){if(al.empty()){dead=true;return;}if(!hasClause||al.size()<best.size()){best=move(al);hasClause=true;}};
 // A far pair not already witnessed needs one marked edge between terminal marks.
 for(int z:s.far)for(int w:s.far)if(z<w&&!g.has(z,w)&&!g.path(z,w,5)){
  vector<Alt> al;for(auto[a,b]:o.edges){Graph h=g;h.edge(a,b);if(h.path(z,w,5))al.push_back({a,b});}offer(move(al));if(dead)return;
 }
 // A mark not incident with a multiport needs an old or fresh marked neighbor.
 for(int a:s.marks)if(!s.multi[a]&&!(fresh&bit(a))){bool yes=false;for(int b:s.marks)if(a!=b&&g.has(a,b))yes=true;if(yes)continue;vector<Alt>al;for(auto[u,v]:o.edges)if(u==a||v==a)al.push_back({u,v});if(o.fresh&bit(a))al.push_back({a,-1});offer(move(al));if(dead)return;}
 // A missing far-to-hub four-path needs a marked neighbor of a length-two terminal mark of that hue.
 for(int z:s.far)for(int h=0;h<2;h++)if(!g.path(z,X+h,4)){
  bool yes=false;for(int a:s.marks)if(s.typ[a]==3+h&&(fresh&bit(a))&&g.path(z,a,2))yes=true;if(yes)continue;
  vector<Alt> al;for(auto[a,b]:o.edges){Graph gg=g;gg.edge(a,b);if(gg.path(z,X+h,4))al.push_back({a,b});}for(int a:s.marks)if(s.typ[a]==3+h&&(o.fresh&bit(a))&&g.path(z,a,2))al.push_back({a,-1});offer(move(al));if(dead)return;
 }
 if(hasClause){for(auto[a,b]:best){if(b<0)solve(s,g,fresh|bit(a),required,q0);else{Graph gg=g;gg.edge(a,b);solve(s,gg,fresh,required,q0);}}return;}
 survivors++;survivor<<"SURVIVOR "<<patid<<" rho "<<rho<<" Q "<<Q<<" f "<<s.far.size()<<" N "<<s.g.n<<" edges ";for(int a=0;a<s.g.n;a++)for(int b=a+1;b<s.g.n;b++)if(g.has(a,b))survivor<<a<<'-'<<b<<',';survivor<<" marks ";for(int a:s.marks)survivor<<a<<':'<<s.typ[a]<<':'<<s.charged[a]<<':'<<s.low[a]<<':'<<s.multi[a]<<':'<<bool(fresh&bit(a))<<',';survivor<<" far ";for(int z:s.far)survivor<<z<<',';survivor<<'\n';survivor.flush();
}
void testlink(const State&s,int q0){linktests++;int rho=max(3,s.g.rank().first);if(rho+4+max({0,q0,lowReq(s)})>(int)s.far.size())return;rankpass++;Graph g=withhubs(s);if(g.c6())return;c6pass++;if(!leafNecessary(s,g))return;leafpass++;Options o=optimistic(s,g);if(!optNecessary(s,g,o))return;optpass++;cout<<patid<<' '<<q0<<' '<<s.g.n<<' '<<s.marks.size()<<' '<<s.far.size()<<' '<<s.bs.size();for(int a:s.marks)cout<<' '<<a<<' '<<s.typ[a]<<' '<<s.charged[a]<<' '<<s.low[a]<<' '<<s.multi[a];for(int z:s.far)cout<<' '<<z;for(int u:s.bs)cout<<' '<<u;for(int a=0;a<s.g.n;a++)for(int b=a+1;b<s.g.n;b++)if(s.g.has(a,b))cout<<' '<<a<<' '<<b;cout<<'\n';U req=0;for(int a:s.marks)if(!s.multi[a])req|=bit(a);solve(s,g,0,req,q0);}
void linkrec(const State&s,const Plan&p,int j,U used){if(j==p.m+p.l){testlink(s,p.q0);return;}int len=j<p.m?4:5;vector<int>A;for(int a:s.marks)if(!s.charged[a]&&!(used&bit(a)))A.push_back(a);A.push_back(-3);A.push_back(-4); // fresh hues
 for(int aa:A){State u=s;int a=aa<0?freshmark(u,-aa):aa;vector<int>B;for(int b:s.marks)if(!s.charged[b]&&!(used&bit(b))&&b!=a)B.push_back(b);B.push_back(-3);B.push_back(-4);
  for(int bb:B){if(aa>=0&&bb>=0&&aa>bb)continue;if(aa<0&&bb>=0)continue; // existing before fresh, pair unordered
   if(aa<0&&bb<0&&aa<bb)continue;State t=u;int b=bb<0?freshmark(t,-bb):bb;if(len==4&&t.typ[a]==t.typ[b])continue;
   int x=t.g.add(),y=t.g.add();t.typ[x]=t.typ[y]=0;t.bs.push_back(x);t.bs.push_back(y);t.g.edge(a,x);t.g.edge(y,b);int prev=x;for(int k=0;k<len-3;k++){int z=t.g.add();t.typ[z]=1;t.g.edge(prev,z);prev=z;t.far.push_back(z);}t.g.edge(prev,y);t.pc[a]++;t.pc[b]++;t.low[a]=t.low[b]=true;
   // Partial rank/required-leafless lower bound with all planned far vertices.
   int remain=p.m+p.l-j-1;int upper=(int)s.far.size()+p.f0; // overestimate safe at nonfirst step
   if(max(3,t.g.rank().first)+4+max({0,p.q0,lowReq(t)})>upper)continue;
   Graph g=withhubs(t);if(g.c6())continue;
   linkrec(t,p,j+1,used|bit(a)|bit(b));
  }
 }
}
void finish(const State&s){finals++;int rho=max(3,s.g.rank().first),fa=s.far.size();if(planMargin(s,rho,fa)<0)return;Graph g=withhubs(s);if(g.c6()||!leafNecessary(s,g))return;Options o=optimistic(s,g);if(!optNecessary(s,g,o))return;corepass++;
 for(auto p:plans)if(rho+4+max({0,p.q0,lowReq(s)})<=fa+p.f0)linkrec(s,p,0,0);
}
void integrate(const State&s,int idx,int totalfar);
void maprec(const State&s,const Piece&p,int idx,int flip,int pos,vector<int>&mapping,U used,int totalfar){if(pos==p.m){
 // Necessary cross-far condition: shared terminal mark with lengths 2+3,
 // or two distinct uncharged same-hue length-two marks.
 for(int i=0;i<(int)s.far.size();i++)for(int j=0;j<(int)p.near.size();j++){
  bool ok=false;for(int a=0;a<p.m;a++)if(mapping[a]>=0 && (((s.near[i]&bit(mapping[a]))&&(p.longer[j]&bit(a)))||((s.longer[i]&bit(mapping[a]))&&(p.near[j]&bit(a))))){ok=true;break;}
  if(!ok){for(int a=0;a<p.m&&!ok;a++)if((p.near[j]&bit(a))&&!(p.cm>>a&1)&&(mapping[a]<0||!s.charged[mapping[a]])){
   U v=s.near[i];while(v){int b=first(v);v&=v-1;if(mapping[a]==b||s.charged[b]||s.typ[b]!=3+((p.hue>>a&1)^flip))continue;
    bool chargedLater=false;for(int z=0;z<p.m;z++)if(mapping[z]==b&&(p.cm>>z&1))chargedLater=true;if(!chargedLater){ok=true;break;}
   }
  }}if(!ok)return;
 }
 matches++;State t=addpiece(s,p,mapping,flip);if(max(3,t.g.rank().first)+2>totalfar)return;Graph g=withhubs(t);if(g.c6())return;
 if(idx+1==(int)choice.size())finish(t);else integrate(t,idx+1,totalfar);return;}
 mapping[pos]=-1;maprec(s,p,idx,flip,pos+1,mapping,used,totalfar);
 for(int a:s.marks){if(used&bit(a))continue;if(s.typ[a]!=3+((p.hue>>pos&1)^flip))continue;if((s.charged[a]&&((p.cm>>pos&1)||p.mLow[pos]))||(s.low[a]&&(p.cm>>pos&1)))continue;mapping[pos]=a;maprec(s,p,idx,flip,pos+1,mapping,used|bit(a),totalfar);}
}
void integrate(const State&s,int idx,int totalfar){const Piece&p=*choice[idx];vector<int>mp(p.m,-1);if(idx==0){State t=addpiece(s,p,mp,0);if(choice.size()==1)finish(t);else integrate(t,idx+1,totalfar);return;}attempt++;for(int flip=0;flip<2;flip++)maprec(s,p,idx,flip,0,mp,0,totalfar);}
void combinations(int pos,int start,int f,int lr,int h,int p){if(pos==(int)pat.size()){combs++;if(f<max(3,lr)+2||h>4||p>7)return;if(h<2*count(pat.begin(),pat.end(),0))return;State s;integrate(s,0,f);return;}int e=pat[pos];for(int i=start;i<(int)types[e].size();i++){auto&v=types[e][i];if(h+v.h>4||p+v.p>7)continue;choice.push_back(&v);combinations(pos+1,pos+1<(int)pat.size()&&pat[pos+1]==e?i:0,f+v.fr,lr+v.lr,h+v.h,p+v.p);choice.pop_back();}}
int main(int argc,char**argv){for(int m=0;m<=5;m++)for(int l=0;l<=2;l++)if(m+2*l<=5&&!(l==2&&m)&&!(l==1&&m>3)){int f0=m+2*l;plans.push_back({m,l,f0,f0*f0-m-4*l});}
 ifstream in(argv[1]);int ns;in>>ns;for(int i=0;i<ns;i++){Shape z;int ne;in>>z.b>>z.c>>z.r>>ne;for(int j=0,u,v;j<ne;j++){in>>u>>v;z.edges.push_back({u,v});}shapes.push_back(z);}ifstream fi(argv[2]);int nt;fi>>nt;for(int i=0;i<nt;i++){Piece p;fi>>p.sid>>p.e>>p.b>>p.c>>p.r>>p.k>>p.m>>p.h>>p.l>>p.cm>>p.hue;p.fr=p.c+__builtin_popcount((unsigned)p.l);p.lr=p.r+p.k-p.m;p.p=__builtin_popcount((unsigned)p.cm);p.deg.assign(p.b,0);p.mCount.assign(p.m,0);p.mLow.assign(p.m,0);p.mMulti.assign(p.m,0);int n=p.b+p.c;Graph g;g.n=n+p.m+p.b;for(auto [u,v]:shapes[p.sid].edges)g.edge(u,v);for(int j=0,u,a;j<p.k;j++){fi>>u>>a;p.ports.push_back({u,a});p.deg[u]++;p.mCount[a]++;g.edge(u,n+a);}for(auto[u,a]:p.ports){if(pop(g.a[u])<3)p.mLow[a]=1;if(p.deg[u]>1)p.mMulti[a]=1;}
 vector<int>F;for(int j=p.b;j<n;j++)F.push_back(j);for(int j=0;j<p.b;j++)if(p.l>>j&1){g.edge(j,n+p.m+j);F.push_back(n+p.m+j);}
 for(int z:F){U near=0,lo=0;for(int a=0;a<p.m;a++){int A=n+a;for(int u=0;u<n;u++)if(g.has(z,u)){if(g.has(u,A))near|=bit(a);for(int v=0;v<n;v++)if(v!=z&&g.has(u,v)&&g.has(v,A))lo|=bit(a);}}p.near.push_back(near);p.longer.push_back(lo);}types[p.e].push_back(p);}
 vector<vector<int>>patterns={{4},{4,0},{4,0,0},{3,1},{3,1,0},{3,1,0,0},{2,2},{2,2,0},{2,2,0,0},{2,1,1},{2,1,1,0},{2,1,1,0,0},{1,1,1,1},{1,1,1,1,0},{1,1,1,1,0,0}};patid=stoi(argv[3]);pat=patterns[patid];survivor.open(argv[4]);combinations(0,0,0,0,0,0);cerr<<"PATTERN "<<patid<<" combos "<<combs<<" attempts "<<attempt<<" matches "<<matches<<" finals "<<finals<<" corepass "<<corepass<<" linktests "<<linktests<<" rankpass "<<rankpass<<" c6pass "<<c6pass<<" leafpass "<<leafpass<<" optimistic "<<optpass<<" choicecalls "<<choicecalls<<" survivors "<<survivors<<"\n";
}
