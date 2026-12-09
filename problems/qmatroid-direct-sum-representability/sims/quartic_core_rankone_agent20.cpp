// Restricted exact rank-one quartic census: scattered-core radicals only.
// Compile with the pinned quartic_rankone.cpp copied to
// quartic_rankone_library.hpp and only its final main renamed.
#include "quartic_rankone_library.hpp"
#include <set>

struct LinePlace { pair<int,int> logs; int residual; };
static const int raw_expected[31]={1289,1256,1296,1326,1305,1345,1361,1353,1293,1322,1270,1258,1268,1290,1332,1294,1326,1314,1298,1330,1296,1317,1292,1352,1350,1332,1278,1344,1392,1408,1248};
static const int good_expected[31]={21,22,22,22,24,24,25,26,28,28,20,20,22,24,24,23,26,27,31,31,19,23,22,24,22,31,35,30,42,22,42};
static const int group_expected[31]={1,1,1,1,1,1,1,1,1,1,2,2,2,2,2,2,2,2,2,2,3,3,4,4,6,6,6,8,24,32,96};

struct SmallLines {
 const Field& E;
 vector<Point> lp;
 vector<int> inverse,counts,residual;
 vector<uint8_t> tangent;
 SmallLines(const Field& k):E(k),inverse(125){
  for(int a=1;a<125;a++){for(int b=1;b<125;b++)if(E.mul[a][b]==1){inverse[a]=b;break;}assert(inverse[a]);}
  for(int a=0;a<125;a++)for(int b=0;b<125;b++)lp.push_back({1,a,b});
  for(int a=0;a<125;a++)lp.push_back({0,1,a});
  lp.push_back({0,0,1}); assert(lp.size()==15751);
  counts.resize(lp.size());residual.resize(lp.size(),-1);tangent.resize(lp.size());
 }
 int id(Point p)const{
  int i=0;while(i<3&&!p[i])i++;assert(i<3);
  int a=inverse[p[i]];for(int &x:p)x=E.mul[x][a];
  if(p[0])return 125*p[1]+p[2];
  return p[1]?15625+p[2]:15750;
 }
 Point frob(Point p)const{for(int&x:p)x=E.frob[x];return p;}
 void add_point(Point p,int t,const Vec& f){
  auto es=exps(4);Point g{};
  for(int j=0;j<3;j++)for(int i=0;i<15;i++)g[j]=E.add[g[j]][E.mul[f[i]][E.partial(p,es[i],j)]];
  tangent[id(g)]=1;
  int i=0;while(!p[i])i++;int j=(i+1)%3,k=(i+2)%3;
  for(int a=0;a<=125;a++){
   Point l{};l[j]=a<125?1:0;l[k]=a<125?a:1;
   l[i]=E.mul[4][E.mul[inverse[p[i]]][E.add[E.mul[l[j]][p[j]]][E.mul[l[k]][p[k]]]]];
   int h=id(l);counts[h]++;residual[h]=t;
  }
 }
 vector<pair<Point,int>> selected(const vector<Place>&T,const Vec&f){
  for(int t=0;t<(int)T.size();t++){Point p=T[t].p;for(int i=0;i<3;i++){add_point(p,t,f);p=frob(p);}assert(p==T[t].p);}
  assert(accumulate(counts.begin(),counts.end(),0)==(int)T.size()*3*126);
  vector<pair<Point,int>> r;
  for(int i=0;i<(int)lp.size();i++)if(counts[i]==1&&!tangent[i]){
   auto l=lp[i];Mat m{dg(l[0],3),dg(l[1],3),dg(l[2],3)};
   if(matrank(m,3)!=3)continue;
   Point l1=frob(l),l2=frob(l1);assert(l!=l1&&l!=l2&&l1!=l2);
   if(l<l1&&l<l2){assert(residual[i]>=0);r.emplace_back(l,residual[i]);}
  }
  return r;
 }
};

Vec embedding(const BigField& F,const Field&E){
 Poly p;p.a[0]=p.a[1]=p.a[3]=1;p.trim();auto rr=roots(F,p);assert(rr.size()==3);
 int z=rr[0],z2=F.mul(z,z);Vec em(125);set<int> seen;
 for(int a=0;a<125;a++){auto d=dg(a,3);em[a]=add9(d[0],add9(sc9(z,d[1]),sc9(z2,d[2])));assert(F.pow(em[a],125)==em[a]);assert(seen.insert(em[a]).second);}
 for(int a=0;a<125;a++)for(int b=0;b<125;b++){assert(em[E.add[a][b]]==add9(em[a],em[b]));assert(em[E.mul[a][b]]==F.mul(em[a],em[b]));}
 return em;
}

pair<int,int> frob_min(pair<int,int> p){
 auto r=p;for(int i=1;i<9;i++){p.first=p.first*5%M;p.second=p.second*5%M;r=min(r,p);}return r;
}

bool pgl_min(const BigField&F,pair<int,int> p,const vector<Auto>&G){
 int x=F.ex[p.first],y=F.ex[p.second];int cache[125];fill(cache,cache+125,-1);
 auto loglin=[&](int a){int &z=cache[a];if(z<0){int v=add9(add9(sc9(x,a%5),sc9(y,a/5%5)),a/25);assert(v);z=F.lg[v];}return z;};
 for(auto&g:G){int z=loglin(g.row[2]);pair<int,int> r{(loglin(g.row[0])-z+M)%M,(loglin(g.row[1])-z+M)%M};if(frob_min(r)<p)return false;}return true;
}

pair<int,int> point_from_line(const BigField&F,const Vec&em,Point l,const Vec&f){
 assert(l[0]&&l[1]&&l[2]); // independent E coefficients
 int slope=F.mul(sc9(em[l[0]],4),F.inverse(em[l[1]]));
 int intercept=F.mul(sc9(em[l[2]],4),F.inverse(em[l[1]]));
 auto es=exps(4);Poly fy;
 const int bc[5][5]={{1},{1,1},{1,2,1},{1,3,3,1},{1,4,6,4,1}};
 for(int i=0;i<15;i++)if(f[i])for(int j=0;j<=es[i][1];j++){
  int coeff=sc9(F.mul(F.pow(slope,j),F.pow(intercept,es[i][1]-j)),f[i]*bc[es[i][1]][j]%5);
  fy.a[es[i][0]+j]=add9(fy.a[es[i][0]+j],coeff);
 }
 fy.trim();assert(fy.d==3||fy.d==4);auto rr=roots(F,fy);assert((int)rr.size()==fy.d);
 int n=0,small=0;pair<int,int> p{-1,-1};
 for(int x:rr){
  int y=add9(F.mul(slope,x),intercept);
  if(F.pow(x,125)==x){assert(F.pow(y,125)==y);small++;continue;}
  assert(x&&y);int z=0;for(int i=0;i<15;i++)if(f[i])z=add9(z,sc9(F.mul(F.pow(x,es[i][0]),F.pow(y,es[i][1])),f[i]));assert(z==0);
  auto r=frob_min({F.lg[x],F.lg[y]});if(n)assert(r==p);else p=r;n++;
 }
 assert(n==3&&small==fy.d-3);return p;
}

int main(int argc,char**argv){
 assert(argc>=2);int ci=atoi(argv[1])-1;assert(ci>=0&&ci<31);
 int limit=argc>2?atoi(argv[2]):INT_MAX;
 BigField F;Field E(3,{1,1,0});auto em=embedding(F,E);
 Vec f(curves[ci].begin(),curves[ci].end());auto T=getplaces(E,f);
 SmallLines L(E);auto lines=L.selected(T,f);assert((int)lines.size()==raw_expected[ci]);
 auto G=automorphisms(f);assert((int)G.size()==group_expected[ci]);
 vector<vector<uint8_t>> good(T.size(),vector<uint8_t>(T.size()));
 for(int i=0;i<(int)T.size();i++){
  int g=0;for(int j=0;j<(int)T.size();j++){good[i][j]=(matrank(join(T[i].c2,i==j?T[i].j2:T[j].c2),6)==6);g+=good[i][j];}assert(g==good_expected[ci]);
 }
 vector<LinePlace> pts;set<pair<int,int>> seen;
 for(auto& [l,r]:lines){
  auto p=point_from_line(F,em,l,f);assert(seen.insert(p).second);
  if(pgl_min(F,p,G))pts.push_back({p,r});
 }
 cout<<"RAW curve="<<ci+1<<" raw="<<lines.size()<<" PGL="<<G.size()<<" points="<<pts.size()<<" T="<<T.size()<<" good="<<good_expected[ci]<<endl;
 vector<Mat>Cnum;for(auto&t:T)Cnum.push_back(numerator_space(t,f));
 Mark marker;uint64_t total=0,eligible=0,excluded=0,holes=0,visits=0;
 int hi=min(limit,(int)pts.size());
 for(int i=0;i<hi;i++){
  auto [p,r]=pts[i];auto [e,h]=p;int x=F.ex[e],y=F.ex[h];auto mons=F.mon3(x,y);Quotient Q(F,x,y);
  for(int t=0;t<(int)T.size();t++){
   total++;vector<int>C;for(auto&u:Cnum[t])C.push_back(F.eval(u,mons));
   Mat rows;for(int u:C){rows.push_back(dg(u,9));rows.push_back(dg(F.mul(u,x),9));}
   bool ok=(matrank(rows,9)==9);assert(ok==bool(good[r][t]));if(!ok)continue;
   eligible++;auto B=F.dual(C);int z=marker.run(F,Q,B,visits,1);
   if(z){cout<<"HOLES curve="<<ci+1<<" P="<<i<<" t="<<t<<" residual="<<r<<" holes="<<z<<" e="<<e<<" h="<<h<<endl;holes+=z;}
   else excluded++;
  }
  if(i==0||i%100==99||i+1==hi)cout<<"PROGRESS curve="<<ci+1<<" i="<<i<<" eligible="<<eligible<<" excluded="<<excluded<<" holes="<<holes<<" visits="<<visits<<endl;
 }
 assert(total==(uint64_t)hi*T.size()&&eligible==(uint64_t)hi*good_expected[ci]);
 cout<<"TOTAL curve="<<ci+1<<" raw="<<lines.size()<<" points="<<pts.size()<<" tested="<<hi<<" T="<<T.size()<<" good="<<good_expected[ci]<<" total="<<total<<" eligible="<<eligible<<" excluded="<<excluded<<" holes="<<holes<<" visits="<<visits<<endl;
}
