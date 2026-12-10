// Reconstruct the quotient-to-physical map H in coordinates of the basis row B.
// This also covers coincident actual A,C hyperplanes (rank H=3).
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <functional>
#include <iostream>
#include <map>
#include <vector>
#include <unordered_set>
using namespace std;using Vec=vector<int>;using Mat=vector<Vec>;using U=uint64_t;
int m(int x){x%=5;return x<0?x+5:x;}int iv(int x){static int a[]={0,1,3,2,4};assert(x);return a[x];}
struct Sys {int n,rank=0;bool ok=true;Mat p;Sys(int n):n(n),p(n){}void add(Vec a,int b){if(!ok)return;assert(a.size()==(size_t)n);for(int &x:a)x=m(x);a.push_back(m(b));for(int j=0;j<n;j++)if(a[j]){if(p[j].empty()){int c=iv(a[j]);for(int k=j;k<=n;k++)a[k]=m(a[k]*c);p[j]=move(a);rank++;return;}int c=a[j];for(int k=j;k<=n;k++)a[k]=m(a[k]-c*p[j][k]);}if(a[n])ok=false;}
 pair<Vec,Mat> solutions()const{assert(ok);Vec x(n);Mat U;for(int j=n-1;j>=0;j--)if(!p[j].empty()){int t=p[j][n];for(int k=j+1;k<n;k++)t-=p[j][k]*x[k];x[j]=m(t);}for(int j=0;j<n;j++)if(p[j].empty()){Vec u(n);u[j]=1;for(int k=n-1;k>=0;k--)if(!p[k].empty()){int t=0;for(int l=k+1;l<n;l++)t-=p[k][l]*u[l];u[k]=m(t);}U.push_back(u);}return {x,U};}
};
void each(Vec x,const Mat&U,const function<void(const Vec&)>&f,int j=0){if(j==(int)U.size()){f(x);return;}for(int k=0;k<5;k++){each(x,U,f,j+1);for(int i=0;i<(int)x.size();i++)x[i]=m(x[i]+U[j][i]);}}
int ell(int d,int k){return k!=0&&k!=d;}int idx(int d,int s){if(!s)return 0;for(int i=1;i<4;i++)if(i!=d)return i;abort();}
int ti[4][4][4],pi[4][4];
Vec coeff(const Vec&a,const Vec&b,const Vec&c,int n=20){Vec z(n);for(int i=0;i<4;i++)for(int j=0;j<4;j++)for(int k=0;k<4;k++)z[ti[i][j][k]]+=a[i]*b[j]*c[k];return z;}
Vec decode(int x){Vec a(4);for(int&i:a){i=x%5;x/=5;}return a;}
Mat embed(const Mat&X,const Mat&P){Mat A(4,Vec(4));for(int i=0;i<4;i++)for(int j=0;j<4;j++)for(int k=0;k<3;k++)A[i][j]=m(A[i][j]+X[i][k]*P[k][j]);return A;}
int rank5(const Mat&A,int n){Sys s(n);for(auto&v:A)s.add(v,0);return s.rank;}
Vec bil(const Vec&x,const Vec&y,int slice){Vec z(40);for(int i=0;i<4;i++)for(int j=0;j<4;j++)z[10*slice+pi[i][j]]+=x[i]*y[j];return z;}
void addto(Vec&a,const Vec&b){for(int i=0;i<(int)a.size();i++)a[i]+=b[i];}
Sys first(const Mat&A,const Mat&C){Sys s(40);for(int i=0;i<4;i++)for(int j=0;j<4;j++)s.add(bil(A[i],C[i^j],j),1);
 for(int j=0;j<4;j++)for(int k=0;k<4;k++){Vec z(40);for(int h=0;h<4;h++)addto(z,bil(A[h],C[k^h],j^h));s.add(z,2);}
 for(int d=1;d<4;d++)for(int t=0;t<2;t++)for(int k=0;k<4;k++){int i=idx(d,t),j=idx(d,1^t^ell(d,k));auto z=bil(A[i],A[i^d],k);addto(z,bil(C[j],C[j^d],k^d));s.add(z,1);}return s;}
// All 32 necessary equations in H: symmetry of pullback T_W and G1(A,C).
using W=uint32_t;struct F{W a,b,c;};
F add5(F x,F y){W s=x.a^y.a,t=x.a&y.a,u=x.b^y.b,v=x.b&y.b,w=u^t,k=v|(u&t);W j=x.c^y.c,l=j^k,h=(x.c&y.c)|(j&k);W ge=h|(l&(w|s)),bor=ge&~s;return {s^ge,w^bor,l^ge^(bor&~w)};}
F times(F x,int n){F r{};for(int i=0;i<n;i++)r=add5(r,x);return r;}
int at(F x,int i){return ((x.a>>i)&1)+2*((x.b>>i)&1)+4*((x.c>>i)&1);}
F pack(const Vec&v){F x{};for(int i=0;i<(int)v.size();i++){int n=m(v[i]);x.a|=(W)(n&1)<<i;x.b|=(W)((n>>1)&1)<<i;x.c|=(W)((n>>2)&1)<<i;}return x;}
// Eliminate the six unknown B-pair covectors from G4(A/C singleton),
// retaining exact affine restrictions on the symmetric pullback cubic T_W.
struct Proj{Mat rows;};
Proj projectT(const Mat&A,const Mat&C){Sys s(44);int pairs[4][4],k=0;for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)pairs[i][j]=pairs[j][i]=k++;
 auto add=[&](Vec t,int pair,const Vec&v){Vec row(44);copy(t.begin(),t.end(),row.begin()+24);if(pair>=0)for(int j=0;j<4;j++)row[4*pair+j]=v[j];s.add(row,1);};
 for(auto*D:{&A,&C})for(int a=0;a<4;a++)for(int b=a+1;b<4;b++)for(int c=b+1;c<4;c++)add(coeff((*D)[a],(*D)[b],(*D)[c]),-1,{});
 for(int side=0;side<2;side++){const Mat&X=side?C:A,&Y=side?A:C;for(int d=1;d<4;d++)for(int t=0;t<2;t++)for(int k=0;k<4;k++){int i=idx(d,t),j=idx(d,1^t^ell(d,k));add(coeff(X[i],X[i^d],Y[k]),pairs[j][j^d],Y[k^d]);}}
 assert(s.ok);Proj p;for(int j=24;j<44;j++)if(!s.p[j].empty())p.rows.emplace_back(s.p[j].begin()+24,s.p[j].end());return p;
}
using Rows=vector<F>;
Rows rowsH(const Vec&z,const Proj&P,bool constant){Rows R;
 for(int v=0;v<4;v++)for(int w=v+1;w<4;w++)for(int t=0;t<4;t++){Vec row(17);for(int i=0;i<4;i++){row[4*i+v]=z[10*i+pi[w][t]];row[4*i+w]=-z[10*i+pi[v][t]];}R.push_back(pack(row));}
 for(auto&a:P.rows){Vec row(17);int j=0;for(int v=0;v<4;v++)for(int w=v;w<4;w++)for(int t=w;t<4;t++){for(int i=0;i<4;i++)row[4*i+v]+=a[j]*z[10*i+pi[w][t]];j++;}if(constant)row[16]=a[20];R.push_back(pack(row));}return R;
}
struct Sys16{F p[16][5];W used=0;int rank=0;
 bool add(F r){for(;;){W z=(r.a|r.b|r.c)&65535U;if(!z)return at(r,16)==0;int j=__builtin_ctz(z),v=at(r,j);if(!(used>>j&1)){F f=times(r,iv(v));p[j][4]=f;p[j][3]=add5(f,f);p[j][2]=add5(p[j][3],f);p[j][1]=add5(p[j][2],f);used|=1U<<j;rank++;return true;}r=add5(r,p[j][v]);}}
 Sys unpack()const{Sys s(16);for(int j=0;j<16;j++)if(used>>j&1){Vec a(17);for(int i=0;i<17;i++)a[i]=at(p[j][4],i);s.p[j]=a;s.rank++;}return s;}
};
void enumrows(Rows r,const vector<Rows>&B,int j,int end,vector<Rows>&out){if(j==end){out.push_back(r);return;}for(int i=0;i<5;i++){enumrows(r,B,j+1,end,out);for(int k=0;k<(int)r.size();k++)r[k]=add5(r[k],B[j][k]);}}
struct Count{U systems=0,assignments=0,syms=0,linear=0,H=0,rank3=0,rank4=0,unique=0,exact=0;map<int,U> dims;};
Mat maprow(const Mat&A,const Mat&H){Mat R(4,Vec(4));for(int i=0;i<4;i++)for(int j=0;j<4;j++)for(int k=0;k<4;k++)R[i][j]=m(R[i][j]+A[i][k]*H[j][k]);return R;}
bool exact(const Mat&A,const Mat&C){Mat B(4,Vec(4));for(int i=0;i<4;i++)B[i][i]=1;Sys s(20);const Mat*rows[]={&A,&B,&C};for(auto*X:rows)for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)for(int k=j+1;k<4;k++)s.add(coeff((*X)[i],(*X)[j],(*X)[k]),1);
 for(int i=0;i<4;i++)for(int j=0;j<4;j++)s.add(coeff(A[i],B[j],C[i^j]),1);
 for(int j=0;j<4;j++)for(int k=0;k<4;k++){Vec z(20);for(int i=0;i<4;i++)addto(z,coeff(A[i],B[j^i],C[k^i]));s.add(z,2);}
 for(int y=0;y<3;y++)for(int d=1;d<4;d++)for(int t=0;t<2;t++)for(int k=0;k<4;k++){auto&Y=*rows[y];auto&X=*rows[(y+1)%3];auto&Z=*rows[(y+2)%3];int i=idx(d,t),j=idx(d,1^t^ell(d,k));auto z=coeff(X[i],X[i^d],Y[k]);addto(z,coeff(Z[j],Z[j^d],Y[k^d]));s.add(z,1);}return s.ok;}

struct PairEq{F base,aa,bb;};using PE=vector<PairEq>;
// Given Z, each remaining G4 equation is linear in H once the two repeated
// cubic coefficients for its physical B-pair are specified.
vector<PE> pairsH(const Mat&A,const Mat&C,const Vec&z){
 int pairs[4][4],q=0;for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)pairs[i][j]=pairs[j][i]=q++;
 vector<PE> P(6);
 for(int side=0;side<2;side++){
 const Mat&X=side?C:A,&Y=side?A:C;
 for(int d=1;d<4;d++)for(int t=0;t<2;t++)for(int k=0;k<4;k++){
 int i=idx(d,t),j=idx(d,1^t^ell(d,k)),l=j^d;if(j>l)swap(j,l);
 Vec base(17),aa(17),bb(17);base[16]=1;
 for(int b=0;b<4;b++){
 int h=0;for(int u=0;u<4;u++)for(int v=0;v<4;v++)h+=X[i^d][u]*Y[k][v]*z[10*b+pi[u][v]];
 for(int v=0;v<4;v++){base[4*b+v]=m(h*X[i][v]+((b!=j&&b!=l)?Y[k^d][v]:0));if(b==j)aa[4*b+v]=Y[k^d][v];if(b==l)bb[4*b+v]=Y[k^d][v];}}
 P[pairs[j][l]].push_back({pack(base),pack(aa),pack(bb)});
 }}for(auto&p:P)assert(p.size()==8);return P;
}
void branchH(const Sys16&q,const vector<PE>&P,int j,const function<void(const Sys16&)>&f){
 if(j==6||q.rank>=14){f(q);return;}
 // Enumerate all choices. Identical augmented affine spaces can be retained
 // more than once without affecting exhaustiveness.
 for(int a=0;a<5;a++)for(int b=0;b<5;b++){Sys16 t=q;bool ok=true;for(auto&r:P[j])if(!(ok=t.add(add5(r.base,add5(times(r.aa,a),times(r.bb,b))))))break;if(ok)branchH(t,P,j+1,f);}
}
void enumvec(Vec z,const Mat&U,int j,int end,vector<Vec>&out){if(j==end){out.push_back(z);return;}for(int k=0;k<5;k++){enumvec(z,U,j+1,end,out);for(int i=0;i<(int)z.size();i++)z[i]=m(z[i]+U[j][i]);}}
void run(const Mat&A,const Mat&C,int expected,Count&ct){ct.systems++;Sys s=first(A,C);assert(s.ok&&s.rank==expected);auto [z,U]=s.solutions();int d=U.size();ct.dims[d]++;
 Proj P=projectT(A,C);Rows base=rowsH(z,P,true),zero(base.size());vector<Rows> R;for(auto&v:U)R.push_back(rowsH(v,P,false));unordered_set<uint64_t> seen;vector<Rows>L,RR;enumrows(base,R,0,d/2,L);enumrows(zero,R,d/2,d,RR);vector<Vec>ZL,ZR;enumvec(z,U,0,d/2,ZL);enumvec(Vec(40),U,d/2,d,ZR);for(int li=0;li<(int)L.size();li++)for(int ri=0;ri<(int)RR.size();ri++){auto&l=L[li];auto&r=RR[ri];ct.assignments++;Sys16 q;for(int k=0;k<24&&q.rank<16;k++)assert(q.add(add5(l[k],r[k])));if(q.rank==16)continue;ct.syms++;bool ok=true;for(int k=24;k<(int)l.size()&&ok;k++)ok=q.add(add5(l[k],r[k]));if(!ok)continue;ct.linear++;auto test=[&](const Sys16&qq){auto [x,W]=qq.unpack().solutions();each(x,W,[&](const Vec&v){ct.H++;Mat H(4,Vec(4));for(int i=0;i<4;i++)for(int j=0;j<4;j++)H[i][j]=v[4*i+j];int r=rank5(H,4);if(r<3)return;Mat X=maprow(A,H),Z=maprow(C,H);if(rank5(X,4)!=3||rank5(Z,4)!=3)return;if(r==3)ct.rank3++;else ct.rank4++;uint64_t key=0;for(int a:v)key=5*key+a;if(!seen.insert(key).second)return;ct.unique++;if(exact(X,Z)){ct.exact++;cerr<<"SURVIVOR rank "<<r<<"\n";for(auto&row:X){for(int a:row)cerr<<a;cerr<<" ";}cerr<<"\n";for(auto&row:Z){for(int a:row)cerr<<a;cerr<<" ";}cerr<<"\n";abort();}});};if(q.rank>=12)test(q);else{Vec v(40);for(int i=0;i<40;i++)v[i]=m(ZL[li][i]+ZR[ri][i]);branchH(q,pairsH(A,C,v),0,test);}}}
int main(int argc,char**argv){assert(argc==5);int p=0;for(int i=0;i<4;i++)for(int j=i;j<4;j++)pi[i][j]=pi[j][i]=p++;p=0;for(int i=0;i<4;i++)for(int j=i;j<4;j++)for(int k=j;k<4;k++){array<int,3>a={i,j,k};do{ti[a[0]][a[1]][a[2]]=p;}while(next_permutation(a.begin(),a.end()));p++;}
 ifstream in(argv[1]);assert(in);vector<array<Mat,2>>types;int a;while(in>>a){array<Mat,2>X={Mat(4,Vec(3)),Mat(4,Vec(3))};X[0][0][0]=a;for(int h=0;h<2;h++)for(int i=0;i<4;i++)for(int j=0;j<3;j++)if(h||i||j)in>>X[h][i][j];assert(in);types.push_back(X);}
 ifstream f(argv[2]);assert(f);int id,x,y,z,r,s;int lo=atoi(argv[3]),hi=atoi(argv[4]);int n=0;Count ct;
 while(f>>id>>x>>y>>z>>r>>s){int at=n++;if(at<lo||at>=hi)continue;Mat A=types[id][0];for(auto&v:A)v.push_back(0);Mat C=embed(types[id][1],{decode(x),decode(y),decode(z)});run(A,C,r,ct);if(40-r>=9||at%20==0)cerr<<"done "<<at<<" dim "<<40-r<<" assignments "<<ct.assignments<<"\n";}
 cout<<lo<<" "<<hi<<" systems "<<ct.systems<<" assignments "<<ct.assignments<<" sym "<<ct.syms<<" linear "<<ct.linear<<" H "<<ct.H<<" rank3 "<<ct.rank3<<" rank4 "<<ct.rank4<<" unique "<<ct.unique<<" exact "<<ct.exact<<"\n";for(auto[k,v]:ct.dims)cout<<"dim "<<k<<" "<<v<<"\n";
}
