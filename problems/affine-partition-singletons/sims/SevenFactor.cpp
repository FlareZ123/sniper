#define SEVEN_JETS_LIB
#include "SevenJetsLib.cpp"
#include <sstream>
// Normalized sextic exception; generated independently from SixJets.cpp by SixBase.cpp.
const array<int,6> S0={0,1,17,18,145,179};
const int SL[18][6]={ {},{}, {0,2,16,1,10,8},{}, {3,15,13,8,4,7},{7,6,10,9,5,11},{14,1,3,7,13,8},{16,9,0,10,12,14},{11,8,6,3,12,2},{2,5,14,0,6,13},{8,15,9,16,11,13},{5,1,11,7,0,12},{15,16,1,2,14,3},{12,0,5,10,1,4},{},{9,7,8,6,0,15},{},{} };
struct Factor{const Jet&J;const Ex&ex;const Small&v;U mask;int R[18][B];Row C{};
 Factor(const Jet&J,const Ex&ex,const Small&v,U mask):J(J),ex(ex),v(v),mask(mask){exslopes();for(int i=0;i<VARS;i++)for(int j=0;j<ex.k;j++)C[i]=m(C[i]+v[j]*ex.C[j][i]);}
 void exslopes(){for(int d=0;d<18;d++)for(int i=0;i<B;i++){int z=0;for(int c=0;c<ex.k;c++)z+=ex.r[d][i][c]*v[c];R[d][i]=m(z);}}
 bool find(){for(int p:J.s)for(int q:J.s)if(p!=q)for(int r:J.s)if(r!=p&&r!=q){int a=m(x(r)-x(p)),b=m(x(q)-x(p)),c=m(y(r)-y(p)),d=m(y(q)-y(p));if(!det(a,b,c,d))continue;int loc[6]={},used=0;bool ok=true;for(int i=0;i<6;i++){int pos=17*m(x(p)+a*x(S0[i])+b*y(S0[i]))+m(y(p)+c*x(S0[i])+d*y(S0[i]));auto it=std::find(J.s.begin(),J.s.end(),pos);if(it==J.s.end()){ok=false;break;}loc[i]=it-J.s.begin();used|=1<<loc[i];}if(!ok)continue;assert(__builtin_popcount((unsigned)used)==6);int extra=__builtin_ctz((unsigned)(127^used));int base[18][B]={};for(int h=0;h<18;h++)if(mask>>h&1){int A=m(aa(h)*a+bb(h)*c),Bv=m(aa(h)*b+bb(h)*d);int g=A?m(Bv*iv[A]):17,scale=A?A:Bv;if(!(49140u>>g&1)){ok=false;break;}for(int i=0;i<6;i++)base[h][loc[i]]=m(scale*SL[g][i]);}if(!ok)continue;
 for(int lam=1;lam<17;lam++){int vel[14]={};ok=true;for(int i=0;i<B;i++){int h0=-1,h1=-1;for(int h=0;h<18;h++)if((mask>>h&1)&&ex.D[h].den[i]){if(h0<0)h0=h;else if(h1<0)h1=h;}assert(h1>=0);int A=m(lam*base[h0][i]-R[h0][i]),Bv=m(lam*base[h1][i]-R[h1][i]),delta=iv[det(aa(h0),bb(h0),aa(h1),bb(h1))];vel[2*i]=m((A*bb(h1)-Bv*bb(h0))*delta);vel[2*i+1]=m((aa(h0)*Bv-aa(h1)*A)*delta);for(int h=0;h<18;h++)if((mask>>h&1)&&ex.D[h].den[i])if(m(aa(h)*vel[2*i]+bb(h)*vel[2*i+1]+R[h][i])!=m(lam*base[h][i]))ok=false;}if(!ok)continue;
 // Check equality of derivative polynomials in each selected direction, not merely simple roots.
 for(int h=0;h<18&&ok;h++)if(mask>>h&1)for(int z=0;z<7;z++){int delta=eval(J,C,h,z);for(int i=0;i<B;i++){int prod=1;for(int j=0;j<B;j++)if(i!=j)prod=m(prod*(z-ex.D[h].pr[j]));delta+=prod*m(lam*base[h][i]-aa(h)*vel[2*i]-bb(h)*vel[2*i+1]);}if(m(delta))ok=false;}if(!ok)continue;
 // Candidate's group square residuals and tangent velocities satisfy the quadratic system.
 // A common translation, common radial slope, and arbitrary extra velocity give 5 independent variations.
 Basis V(14);for(int j=0;j<5;j++){Small row(14);for(int i=0;i<B;i++){if(j==0)row[2*i]=1;else if(j==1)row[2*i+1]=1;else if(j==2){row[2*i]=x(J.s[i]);row[2*i+1]=y(J.s[i]);}else if(i==extra)row[2*i+j-3]=1;}assert(V.add(row));}assert(V.r==5);
 const auto&M=maskdata[maskidx[mask]];for(int e=2;e<=9;e++)for(int h=0;h<=9-e;h++){int z=0;for(int k=0;k<11;k++){int g=M.d[k],f=g==17?(h==9-e?16:0):m(M.wt[k]*pw[g][h]);int A=0;for(int i=0;i<B;i++){int ss=m(lam*base[g][i]),tt=m(aa(g)*vel[2*i]+bb(g)*vel[2*i+1]);A+=pw[ex.D[g].pr[i]][e-2]*(ss*ss-tt*tt);}z+=f*m(A);}assert(!m(z));}
 return true;}}
 return false;}
};
int main(){init();masksInit();ifstream in("sevenjet-small.txt");string l;W ok=0,bad=0;while(getline(in,l)){if(l.rfind("QUAD SURV ",0))continue;istringstream ss(l);string q;int idx,k;U mask;int rank;ss>>q>>q>>idx>>q>>k>>q>>mask>>q>>rank>>q;Small v(k);for(int &p:v)ss>>p;ss>>q;S s;for(int &p:s)ss>>p;if(maxline(s)==6)continue;Jet J(s);J.reduce();Trace tr(J);Ex ex(J,tr.basis());int n=14;for(int d=0;d<18;d++)if(mask>>d&1)n+=ex.D[d].groups.size();assert(n-rank==5);Factor F(J,ex,v,mask);if(F.find())ok++;else{bad++;cout<<"FAIL "<<idx<<" "<<mask<<endl;}}cout<<"TOTAL factor "<<ok<<" fail "<<bad<<endl;assert(!bad&&ok==372);}
