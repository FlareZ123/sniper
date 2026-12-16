#define main oldmain233
#include "kernel23394.cpp"
#undef main

struct Orb3 {int a,b,c;Sys K,G;Orb3(int a,int b,int c,Sys K,Sys G):a(a),b(b),c(c),K(K),G(G){} };
vector<array<int,3>> groups3(const vector<array<int,4>>&ps){vector<array<int,3>>out;for(int p=0;p<24;p++)for(int q=0;q<24;q++){int a=ps[p][0],b=ps[q][0];bool ok=true;for(int i=0;i<4;i++)if((ps[p][i]^a)!=(ps[q][i]^b))ok=false;if(!ok)continue;array<int,4>r;for(int i=0;i<4;i++)r[i]=ps[p][i]^b;int c=find(ps.begin(),ps.end(),r)-ps.begin();assert(c<24);out.push_back({p,q,c});}assert(out.size()==96);return out;}
vector<Orb3> abstract333(const vector<R>&B){auto ps=perms();auto tb=transforms(B,ps);auto group=groups3(ps);uint64_t total=0;map<array<int,2>,uint64_t>hist;vector<Orb3>out;
 for(int a=0;a<(int)B.size();a++)for(int b=a;b<(int)B.size();b++)for(int c=b;c<(int)B.size();c++){
  bool ok=true;for(auto g:group){array<int,3>x{tb[a][g[0]],tb[b][g[1]],tb[c][g[2]]};sort(x.begin(),x.end());if(x<array<int,3>{a,b,c}){ok=false;break;}}
  if(!ok)continue;total++;auto s=cross(B[a],B[b],B[c]);if(!s.ok)continue;
  auto ga=g4(B[b],B[a],B[c]),gb=g4(B[a],B[b],B[c]),gc=g4(B[a],B[c],B[b]);if(!ga.ok||!gb.ok||!gc.ok)continue;
  if(gb.rank>ga.rank&&gb.rank>=gc.rank){swap(a,b);auto k=cross(B[a],B[b],B[c]);out.emplace_back(a,b,c,k,gb);hist[{k.n-k.rank,gb.n-gb.rank}]++;swap(a,b);}
  else if(gc.rank>ga.rank){swap(a,c);auto k=cross(B[a],B[b],B[c]);auto g=g4(B[b],B[a],B[c]);out.emplace_back(a,b,c,k,g);hist[{k.n-k.rank,g.n-g.rank}]++;swap(a,c);}
  else {out.emplace_back(a,b,c,s,ga);hist[{s.n-s.rank,ga.n-ga.rank}]++;}
 }
 cout<<"local triple orbits "<<total<<" compatible "<<out.size()<<"\n";uint64_t kcount=0;for(auto[k,n]:hist){uint64_t v=1;for(int i=0;i<k[0];i++)v*=5;kcount+=n*v;cout<<"cross free "<<k[0]<<" G4A free "<<k[1]<<" count "<<n<<"\n";}cout<<"total K assignments "<<kcount<<"\n";return out;
}

struct Aff {int n,f;Vec particular;vector<Vec>basis;Aff(const Sys&s):n(s.n),f(s.n-s.rank),particular(s.n),basis(s.kernel()){
 for(int i=n-1;i>=0;i--)if(!s.p[i].empty()){int z=s.p[i][n];for(int j=i+1;j<n;j++)z-=s.p[i][j]*particular[j];particular[i]=mod(z);}}
 Vec eval(int i)const{Vec x(f+1);x[f]=particular[i];for(int j=0;j<f;j++)x[j]=basis[j][i];return x;}
};
struct BlockAff {int f; vector<vector<vector<Vec>>> z;
 BlockAff(const Orb3&o){Aff K(o.K),G(o.G);f=K.f+G.f;z.assign(3,vector<vector<Vec>>(6,vector<Vec>(6,Vec(f+1))));for(int a=0;a<3;a++)for(int i=0;i<6;i++)for(int j=i;j<6;j++){
  bool cr=i<3&&j>=3;Vec v=cr?K.eval(9*a+3*i+j-3):G.eval(i<3?6*a+id2(3,i,j):18+6*a+id2(3,i-3,j-3));auto &w=z[a][i][j];w[f]=v.back();for(int k=0;k<(int)v.size()-1;k++)w[(cr?0:K.f)+k]=v[k];z[a][j][i]=w;
 }}
 vector<Vec> constraints(const Vec&r)const{vector<Vec>rs;for(int a=0;a<3;a++)for(int i=0;i<6;i++){Vec v(f+1);for(int j=0;j<6;j++)if(r[j])for(int k=0;k<=f;k++)v[k]+=r[j]*z[a][i][j][k];for(int k=0;k<f;k++)v[k]=mod(v[k]);v[f]=mod(-v[f]);rs.push_back(move(v));}return rs;}
};
bool addAll(Sys&s,const vector<Vec>&rows){for(auto &r:rows)if(!s.add(r))return false;return true;}

Sys pure(const R&X){Sys s(10);for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)for(int k=j+1;k<4;k++){Vec v(11);v[10]=1;coeff3(v,0,X[i],X[j],X[k]);s.add(v);}assert(s.ok);return s;}
struct OtherAff {
 int f; vector<vector<Vec>> eq;
 OtherAff(const Orb3&o,const vector<R>&r){Aff B(pure(r[o.b])),C(pure(r[o.c])),GB(g4(r[o.a],r[o.b],r[o.c])),GC(g4(r[o.a],r[o.c],r[o.b]));f=B.f+C.f+GB.f+GC.f;int cb=B.f,gb=cb+C.f,gc=gb+GB.f;
 auto embed=[&](const Aff&a,int i,int off){auto v=a.eval(i);Vec w(f+1);w[f]=v.back();for(int k=0;k<a.f;k++)w[off+k]=v[k];return w;};
 for(int kind=0;kind<4;kind++)for(int i=0;i<3;i++)for(int j=kind==3?0:i;j<3;j++){
  vector<Vec>row;for(int k=0;k<3;k++){
   if(kind==0)row.push_back(embed(GB,6*k+id2(3,i,j),gb));
   if(kind==1)row.push_back(embed(B,id3(3,i,j,k),0));
   if(kind==2)row.push_back(embed(GB,18+6*k+id2(3,i,j),gb));
   if(kind==3)row.push_back(embed(GC,18+6*j+id2(3,i,k),gc));
  }for(int k=0;k<3;k++){
   if(kind==0)row.push_back(embed(GC,6*k+id2(3,i,j),gc));
   if(kind==1)row.push_back(embed(GC,18+6*k+id2(3,i,j),gc));
   if(kind==2)row.push_back(embed(C,id3(3,i,j,k),cb));
   if(kind==3)row.push_back(embed(GB,18+6*i+id2(3,j,k),gb));
  }eq.push_back(move(row));
 }assert(eq.size()==27);}
 vector<Vec> constraints(const Vec&r)const{vector<Vec>rs;for(auto&row:eq){Vec v(f+1);for(int j=0;j<6;j++)if(r[j])for(int k=0;k<=f;k++)v[k]+=r[j]*row[j][k];for(int k=0;k<f;k++)v[k]=mod(v[k]);v[f]=mod(-v[f]);rs.push_back(move(v));}return rs;}
};
struct LineData {Sys a,b;vector<Vec>ra,rb;LineData(Sys a,Sys b,vector<Vec>ra,vector<Vec>rb):a(move(a)),b(move(b)),ra(move(ra)),rb(move(rb)){} };
vector<pair<int,int>> rrefPairs(const vector<Vec>&lines){vector<pair<int,int>>out;vector<int>p(lines.size());for(int i=0;i<(int)lines.size();i++){while(!lines[i][p[i]])p[i]++;}for(int i=0;i<(int)lines.size();i++)for(int j=0;j<(int)lines.size();j++)if(p[i]<p[j]&&!lines[i][p[j]]&&indepParts(lines[i],lines[j]))out.emplace_back(i,j);assert(out.size()==461280);return out;}

struct Emb3 {vector<Vec>basis;vector<int>free;R B,C;};
Emb3 quotient3(const Vec&r,const Vec&s,const R&B,const R&C){Sys sys(6);for(auto t:{r,s}){t.push_back(0);sys.add(t);}auto q=sys.kernel();assert(q.size()==4);vector<Vec>basis(6,Vec(4));vector<int>free;for(int i=0;i<6;i++)if(sys.p[i].empty())free.push_back(i);for(int i=0;i<6;i++)for(int j=0;j<4;j++)basis[i][j]=q[j][i];R bb,cc;for(int i=0;i<4;i++){bb[i]=cc[i]=Vec(4);for(int j=0;j<3;j++)for(int k=0;k<4;k++){bb[i][k]=mod(bb[i][k]+B[i][j]*basis[j][k]);cc[i][k]=mod(cc[i][k]+C[i][j]*basis[3+j][k]);}}return {basis,free,bb,cc};}
using Mat=vector<Vec>;
struct Eval3 {int f; vector<vector<Vec>> m;
 Eval3(const BlockAff&a,const Emb3&e,const Sys&s){Aff h(s);f=h.f;m.assign(3,vector<Vec>(10,Vec(f+1)));for(int b=0;b<3;b++)for(int i=0;i<4;i++)for(int j=i;j<4;j++){auto&v=a.z[b][e.free[i]][e.free[j]];auto&w=m[b][id2(4,i,j)];w[f]=v.back();for(int k=0;k<a.f;k++)if(v[k]){w[f]+=v[k]*h.particular[k];for(int l=0;l<f;l++)w[l]+=v[k]*h.basis[l][k];}for(int&x:w)x=mod(x);}}
 vector<Vec> eval(const Vec&x)const{vector<Vec>Z(3,Vec(10));for(int a=0;a<3;a++)for(int j=0;j<10;j++){auto&v=m[a][j];int k=v.back();for(int i=0;i<f;i++)k+=x[i]*v[i];Z[a][j]=mod(k);}return Z;}
 void sols(function<void(const Mat&)> fn)const{Vec x(f);function<void(int)>rec=[&](int i){if(i==f){fn(eval(x));return;}for(int k=0;k<5;k++){x[i]=k;rec(i+1);}};rec(0);}
};
Sys sym3(const Mat&Z){Sys s(12);for(int a=0;a<3;a++)for(int b=a+1;b<3;b++)for(int l=0;l<4;l++){Vec v(13);for(int k=0;k<4;k++){v[4*a+k]=mod(-Z[b][id2(4,k,l)]);v[4*b+k]=Z[a][id2(4,k,l)];}s.add(v);}return s;}
vector<Orb3> orders333(const vector<R>&r,const vector<Orb3>&src){vector<Orb3> out;for(auto&o:src){array<int,3>t{o.a,o.b,o.c};sort(t.begin(),t.end());set<array<int,3>> seen;for(int i=0;i<3;i++){array<int,3>x{t[i],t[(i+1)%3],t[(i+2)%3]};if(x[1]>x[2])swap(x[1],x[2]);if(!seen.insert(x).second)continue;out.emplace_back(x[0],x[1],x[2],cross(r[x[0]],r[x[1]],r[x[2]]),g4(r[x[1]],r[x[0]],r[x[2]]));}}return out;}

struct Extension3 {
 vector<Vec> M; vector<Vec> N; // coefficients of T, and symbolic coeffs of each A-pair, indexed 6*4
 vector<Vec> P; // elimination rows: linear combination of original equations
 vector<int> piv;
 Extension3(const Emb3&e,const R&A){
  for(const R*X:{&e.B,&e.C})for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)for(int k=j+1;k<4;k++){Vec v(21);v[20]=1;coeff3(v,0,(*X)[i],(*X)[j],(*X)[k]);M.push_back(move(v));N.push_back(Vec(36));}
  // 36 symbolic values for T(a_i,a_j,coordinate k), 6 unordered A frame pairs x4 =24.
  for(int q=0;q<2;q++){const R&X=q?e.B:e.C;const R&Y=q?e.C:e.B;for(int d=1;d<4;d++)for(int k=0;k<4;k++)for(int p=0;p<2;p++){auto[i,j]=pairidx(d,p);auto[l,r]=pairidx(d,1^p^low(d,k));Vec v(21);v[20]=1;coeff3(v,0,X[i],X[j],Y[k]);M.push_back(move(v));Vec n(36);for(int a=0;a<3;a++)for(int b=0;b<3;b++)for(int t=0;t<4;t++)n[4*id2(3,a,b)+t]=mod(n[4*id2(3,a,b)+t]+A[l][a]*A[r][b]*Y[k^d][t]);N.push_back(move(n));}}
  // Simultaneous elimination of T and the symbolic pair coefficients. Store rows with T pivot or residual.
  vector<Vec>m,n;vector<int>pos(20,-1);for(int i=0;i<(int)M.size();i++){auto v=M[i];auto w=N[i];bool ins=false;for(int j=0;j<20;j++)if(v[j]){if(pos[j]<0){int z=inv(v[j]);for(int k=j;k<=20;k++)v[k]=mod(v[k]*z);for(int&x:w)x=mod(x*z);pos[j]=m.size();m.push_back(v);n.push_back(w);piv.push_back(j);ins=true;break;}int z=v[j];auto&u=m[pos[j]];auto&t=n[pos[j]];for(int k=j;k<=20;k++)v[k]=mod(v[k]-z*u[k]);for(int k=0;k<24;k++)w[k]=mod(w[k]-z*t[k]);}if(!ins){m.push_back(v);n.push_back(w);piv.push_back(-1);}}
  M=move(m);N=move(n);
 }
 Sys solve(const Mat&Z,Sys sy)const {for(int i=0;i<(int)M.size();i++)if(piv[i]<0){Vec v(13);v[12]=M[i][20];for(int a=0;a<3;a++)for(int b=a;b<3;b++)for(int t=0;t<4;t++)if(int x=N[i][4*id2(3,a,b)+t])for(int j=0;j<4;j++)v[4*b+j]=mod(v[4*b+j]+x*Z[a][id2(4,j,t)]);if(!sy.add(v))break;}return sy;}
 Sys tensor(const Mat&Z,const Vec&u)const {Sys s(20);Vec vals(24);for(int a=0;a<3;a++)for(int b=a;b<3;b++)for(int t=0;t<4;t++){int z=0;for(int j=0;j<4;j++)z+=u[4*b+j]*Z[a][id2(4,j,t)];vals[4*id2(3,a,b)+t]=mod(z);}for(int i=0;i<(int)M.size();i++)if(piv[i]>=0){Vec v=M[i];for(int k=0;k<24;k++)v[20]=mod(v[20]-N[i][k]*vals[k]);if(!s.add(v))return s;}
  for(int a=0;a<3;a++)for(int i=0;i<4;i++)for(int j=i;j<4;j++){Vec v(21);v[20]=Z[a][id2(4,i,j)];for(int k=0;k<4;k++)v[id3(4,i,j,k)]=u[4*a+k];if(!s.add(v))return s;}return s;}
};
R embedA(const R&A,const Vec&u){R a;for(int i=0;i<4;i++){a[i]=Vec(4);for(int j=0;j<3;j++)for(int k=0;k<4;k++)a[i][k]=mod(a[i][k]+A[i][j]*u[4*j+k]);}return a;}
int tri(const Vec&T,const Vec&a,const Vec&b,const Vec&c){int v=0;for(int i=0;i<4;i++)if(a[i])for(int j=0;j<4;j++)if(b[j])for(int k=0;k<4;k++)if(c[k])v+=a[i]*b[j]*c[k]*T[id3(4,i,j,k)];return mod(v);}
bool validFull(const array<R,3>&r,const Vec&T){for(int a=0;a<3;a++)for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)for(int k=j+1;k<4;k++)if(tri(T,r[a][i],r[a][j],r[a][k])!=1)return false;for(int i=0;i<4;i++)for(int j=0;j<4;j++)if(tri(T,r[0][i],r[1][j],r[2][i^j])!=1)return false;for(int j=0;j<4;j++)for(int k=0;k<4;k++){int v=0;for(int h=0;h<4;h++)v+=tri(T,r[0][h],r[1][j^h],r[2][k^h]);if(mod(v)!=2)return false;}for(int y=0;y<3;y++){int x=(y+1)%3,z=(y+2)%3;for(int d=1;d<4;d++)for(int k=0;k<4;k++)for(int p=0;p<2;p++){auto[i,j]=pairidx(d,p);auto[l,m]=pairidx(d,1^p^low(d,k));if(mod(tri(T,r[x][i],r[x][j],r[y][k])+tri(T,r[z][l],r[z][m],r[y][k^d]))!=1)return false;}}return true;}
bool rank4T(const Vec&T){vector<Vec>z(4,Vec(10));for(int a=0;a<4;a++)for(int i=0;i<4;i++)for(int j=i;j<4;j++)z[a][id2(4,i,j)]=T[id3(4,a,i,j)];return vrank(z,10)==4;}
vector<int> masks333(){vector<int>ms;for(int m=0;m<4096;m++){int x=0,y=0;for(int j=0;j<12;j++)if(m>>j&1){x^=j%4;y^=(j/4)+1;}if(!x&&!y)ms.push_back(m);}assert(ms.size()==256);return ms;}
bool centered(const array<R,3>&r,const Vec&T,const vector<int>&ms){Vec h(4);for(auto&row:r)for(auto&v:row)for(int j=0;j<4;j++)h[j]=mod(h[j]+3*v[j]);Sys s(4);for(int m:ms){Vec v=h;for(int i=0;i<12;i++)if(m>>i&1)for(int j=0;j<4;j++)v[j]=mod(v[j]-r[i/4][i%4][j]);int t=tri(T,v,v,v);v.push_back(mod((m==0?1:m==4095?4:0)-t));if(!s.add(v))return false;}return true;}
bool opposite(const array<R,3>&r){for(int i=0;i<12;i++)for(int j=i+1;j<12;j++){bool same=true;for(int k=0;k<4;k++)if(mod(r[i/4][i%4][k]+r[j/4][j%4][k]))same=false;if(same)return true;}return false;}
Vec flatnorm(const array<R,3>&r){vector<Vec>b;for(auto&row:r)for(auto&v:row)if(b.size()<4){auto y=b;y.push_back(v);if(vrank(y,4)>(int)b.size())b.push_back(v);}assert(b.size()==4);Vec out;for(auto&row:r)for(auto&v:row){Sys s(4);for(int i=0;i<4;i++){Vec t(5);for(int j=0;j<4;j++)t[j]=b[j][i];t[4]=v[i];s.add(t);}s.sols([&](const Vec&x){out.insert(out.end(),x.begin(),x.end());});}return out;}
int main(int argc,char**argv){auto r=rows3();auto orbs=abstract333(r);bool all=argc>3&&string(argv[3])=="all";bool coincOnly=argc>3&&string(argv[3])=="coinc";if(all)orbs=orders333(r,orbs);int lim=argc>1?stoi(argv[1]):orbs.size();int start=argc>2?stoi(argv[2]):0;auto lines=relLines();auto pairs=rrefPairs(lines);uint64_t total=0,total2=0,passA=0,passB=0,coincTotal=0,zcount=0,nonzero=0,usol=0,uRank=0,tSol=0,gvalid=0,rankOK=0,centerOK=0;set<Vec> tuples;auto ms=masks333();map<int,uint64_t>hist,syhist;for(int oi=start;oi<min((int)orbs.size(),start+lim);oi++){auto&o=orbs[oi];BlockAff a(o);OtherAff b(o,r);int good=0,good2=0,pa=0,pb=0,coinc=0;map<int,int>h;map<int,uint64_t>hs;vector<int>idx(lines.size(),-1);vector<LineData>data;for(int i=0;i<(int)lines.size();i++){auto ca=a.constraints(lines[i]);Sys sa(a.f);if(!addAll(sa,ca))continue;good++;auto cb=b.constraints(lines[i]);Sys sb(b.f);if(!addAll(sb,cb))continue;good2++;idx[i]=data.size();data.emplace_back(move(sa),move(sb),move(ca),move(cb));}for(auto [i,j]:pairs){if(idx[i]<0||idx[j]<0)continue;auto&x=data[idx[i]];auto&y=data[idx[j]];auto sa=x.a;if(!addAll(sa,y.ra))continue;pa++;auto sb=x.b;if(!addAll(sb,y.rb))continue;pb++;h[sa.n-sa.rank]++;
// In rank 3, the kernel of B+C has a unique basis with B-part I3.
// Its first two rows occur among the enumerated relation planes.
if(!all&&lines[i][0]==1&&!lines[i][1]&&!lines[i][2]&&!lines[j][0]&&lines[j][1]==1&&!lines[j][2]){for(int c=1;c<125;c++){Vec v={0,0,1,c%5,c/5%5,c/25};int it=lower_bound(lines.begin(),lines.end(),v)-lines.begin();assert(it<(int)lines.size()&&lines[it]==v);if(idx[it]<0)continue;int det=lines[i][3]*(lines[j][4]*v[5]-lines[j][5]*v[4])-lines[i][4]*(lines[j][3]*v[5]-lines[j][5]*v[3])+lines[i][5]*(lines[j][3]*v[4]-lines[j][4]*v[3]);if(!mod(det))continue;auto ta=sa;if(!addAll(ta,data[idx[it]].ra))continue;auto tb=sb;if(!addAll(tb,data[idx[it]].rb))continue;coinc++;}}
if(coincOnly)continue;auto em=quotient3(lines[i],lines[j],r[o.b],r[o.c]);Eval3 ev(a,em,sa);Extension3 ext(em,r[o.a]);ev.sols([&](const Mat&Z){zcount++;if(vrank(Z,10)!=3)return;auto sy=sym3(Z);hs[12-sy.rank]++;if(sy.rank==12)return;auto su=ext.solve(Z,sy);if(!su.ok)return;nonzero++;su.sols([&](const Vec&u){usol++;vector<Vec>fr;for(int a=0;a<3;a++)fr.emplace_back(u.begin()+4*a,u.begin()+4*(a+1));if(vrank(fr,4)!=3)return;uRank++;bool g1=true;for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)for(int k=j+1;k<4;k++){int t=0;for(int a=0;a<3;a++)for(int b=0;b<3;b++)for(int c=0;c<3;c++){int v=r[o.a][i][a]*r[o.a][j][b]*r[o.a][k][c];if(v)for(int x=0;x<4;x++)for(int y=0;y<4;y++)t+=v*fr[b][x]*fr[c][y]*Z[a][id2(4,x,y)];}if(mod(t)!=1)g1=false;}if(!g1)return;auto ar=embedA(r[o.a],u);array<R,3> rows{ar,em.B,em.C};if(opposite(rows))return;auto st=ext.tensor(Z,u);if(!st.ok)return;st.sols([&](const Vec&T){tSol++;if(!validFull(rows,T))return;gvalid++;if(!rank4T(T))return;rankOK++;if(!centered(rows,T,ms))return;centerOK++;tuples.insert(flatnorm(rows));});});});}total+=good;total2+=good2;passA+=pa;passB+=pb;coincTotal+=coinc;cout<<"orbit "<<oi<<" key "<<o.a<<","<<o.b<<","<<o.c<<" free "<<a.f<<","<<b.f<<" compatible lines "<<good<<","<<good2<<" planes "<<pa<<","<<pb<<" coinc "<<coinc<<" hist";for(auto[k,v]:h)cout<<" "<<k<<":"<<v;cout<<" sym";for(auto[k,v]:hs){cout<<" "<<k<<":"<<v;syhist[k]+=v;}cout<<" cumulative "<<nonzero<<","<<usol<<","<<uRank<<","<<tSol<<","<<gvalid<<","<<rankOK<<","<<centerOK<<","<<tuples.size()<<"\n";for(auto[k,v]:h)hist[k]+=v;}cout<<"total lines "<<total<<","<<total2<<"; planes "<<passA<<","<<passB<<"; coincident "<<coincTotal<<"; Z assignments "<<zcount<<"\n";for(auto[k,v]:hist)cout<<"free "<<k<<" count "<<v<<"\n";for(auto[k,v]:syhist)cout<<"sym free "<<k<<" count "<<v<<"\n";cout<<"extension totals "<<nonzero<<","<<usol<<","<<uRank<<","<<tSol<<","<<gvalid<<","<<rankOK<<","<<centerOK<<","<<tuples.size()<<"\n";for(auto&v:tuples){cout<<"TUPLE ";for(int x:v)cout<<x;cout<<"\n";}}
