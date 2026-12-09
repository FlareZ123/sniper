#include <bits/stdc++.h>
using namespace std;
using U=uint32_t;
struct Field {
 int p,e,q;vector<int> modp;vector<vector<int>> ad,mu;vector<int> neg,inv;
 Field(int p_,int e_,int f):p(p_),e(e_),q(1){for(int i=0;i<e;i++)q*=p;modp.resize(e);for(int&x:modp)x=f%p,f/=p;ad.assign(q,vector<int>(q));mu=ad;neg.resize(q);inv.resize(q);
 for(int x=0;x<q;x++)for(int y=0;y<q;y++){int a=x,b=y,base=1,s=0;vector<int>A(e),B(e),C(2*e-1);for(int i=0;i<e;i++){A[i]=a%p;B[i]=b%p;a/=p;b/=p;s+=((A[i]+B[i])%p)*base;base*=p;}ad[x][y]=s;if(!s)neg[x]=y;for(int i=0;i<e;i++)for(int j=0;j<e;j++)C[i+j]+=A[i]*B[j];for(int i=2*e-2;i>=e;i--){int c=(C[i]%p+p)%p;for(int j=0;j<e;j++)C[i-e+j]-=c*modp[j];}base=1;s=0;for(int i=0;i<e;i++){s+=((C[i]%p+p)%p)*base;base*=p;}mu[x][y]=s;if(s==1)inv[x]=y;}
 for(int x=1;x<q;x++)assert(mu[x][inv[x]]==1);
 }
};
struct Calc {
 Field F;int q,L,nu,tr;vector<vector<int>> ad,mu;vector<int> neg,inv,conj,norm,normrep;vector<array<int,4>> digs;vector<U> proj;int e0[2],e1[2];vector<int> roots;U N;
 Calc(int p,int e,int f):F(p,e,f),q(F.q),L(q*q),N(L*L){tr=(p==2?1:0);nu=1;for(;nu<q;nu++){bool ok=true;for(int x=0;x<q;x++)if(F.ad[F.ad[F.mu[x][x]][F.neg[F.mu[tr][x]]]][F.neg[nu]]==0){ok=false;break;}if(ok)break;}assert(nu<q);
 ad.assign(L,vector<int>(L));mu=ad;neg.resize(L);inv.resize(L);conj.resize(L);norm.resize(L);normrep.assign(q,-1);
 for(int x=0;x<L;x++)for(int y=0;y<L;y++){int a=x%q,b=x/q,c=y%q,d=y/q;ad[x][y]=F.ad[a][c]+q*F.ad[b][d];if(!ad[x][y])neg[x]=y;int bd=F.mu[b][d];mu[x][y]=F.ad[F.mu[a][c]][F.mu[nu][bd]]+q*F.ad[F.ad[F.mu[a][d]][F.mu[b][c]]][F.mu[tr][bd]];if(mu[x][y]==1)inv[x]=y;}
 for(int x=0;x<L;x++){conj[x]=F.ad[x%q][F.mu[tr][x/q]]+q*F.neg[x/q];norm[x]=mu[x][conj[x]];assert(norm[x]<q);if(normrep[norm[x]]<0)normrep[norm[x]]=x;if(x)assert(mu[x][inv[x]]==1);}
 digs.resize(N);for(U v=0;v<N;v++){U w=v;for(int i=0;i<4;i++){digs[v][i]=w%q;w/=q;}}
 for(int i=0,base=1;i<4;i++,base*=q){for(U j=0;j<N/(base*q);j++)proj.push_back(base+base*q*j);}
 cerr<<"F="<<q<<" L="<<L<<" omega^2="<<tr<<" omega+"<<nu<<" projective "<<proj.size()<<"\n";
 }
 int lin(int a,int ap,int z){return ad[mu[a][z]][mu[ap][conj[z]]];}
 U add(U x,U y){return ad[x%L][y%L]+L*ad[x/L][y/L];}
 U sc(U x,int s){return mu[x%L][s]+L*mu[x/L][s];}
 U sub(U x,U y){return ad[x%L][neg[y%L]]+L*ad[x/L][neg[y/L]];}
 U T(U x,int a,int ap,int b,int bp){int u=x%L,v=x/L;return neg[lin(b,bp,v)]+L*ad[u][neg[lin(a,ap,v)]];}
 U multLin(U x,int c,int d,int a,int ap,int b,int bp){int u=x%L,v=x/L;int z=mu[d][v];return ad[mu[c][u]][neg[lin(b,bp,z)]]+L*ad[ad[mu[d][u]][mu[c][v]]][neg[lin(a,ap,z)]];}
 bool independent(U x,U y,U z,U w){int A[4][4];for(int j=0;j<4;j++){A[0][j]=digs[x][j];A[1][j]=digs[y][j];A[2][j]=digs[z][j];A[3][j]=digs[w][j];}for(int i=0;i<4;i++){int j=i;while(j<4&&!A[j][i])j++;if(j==4)return false;if(j!=i)for(int k=i;k<4;k++)swap(A[i][k],A[j][k]);int u=F.inv[A[i][i]];for(int l=i+1;l<4;l++)if(A[l][i]){int s=F.neg[F.mu[A[l][i]][u]];for(int k=i+1;k<4;k++)A[l][k]=F.ad[A[l][k]][F.mu[s][A[i][k]]];}}return true;}
 // Invert M0 using Gaussian elimination on augmented matrix, then compose with M1.
 array<U,4> makeS(int a,int ap,int b,int bp){int A[4][8]{};U base=1;array<U,4>M1;for(int i=0;i<4;i++,base*=q){U x=multLin(base,e0[0],e0[1],a,ap,b,bp);M1[i]=multLin(base,e1[0],e1[1],a,ap,b,bp);for(int j=0;j<4;j++)A[j][i]=digs[x][j];A[i][4+i]=1;}
 for(int i=0;i<4;i++){int j=i;while(j<4&&!A[j][i])j++;assert(j<4);if(i!=j)for(int k=0;k<8;k++)swap(A[i][k],A[j][k]);int u=F.inv[A[i][i]];for(int k=i;k<8;k++)A[i][k]=F.mu[A[i][k]][u];for(int l=0;l<4;l++)if(l!=i&&A[l][i]){int s=F.neg[A[l][i]];for(int k=i;k<8;k++)A[l][k]=F.ad[A[l][k]][F.mu[s][A[i][k]]];}}
 array<U,4>S{};for(int i=0;i<4;i++)for(int j=0;j<4;j++)S[i]=add(S[i],sc(M1[j],A[j][4+i]));return S;}
 U apply(const array<U,4>& S,U x){U z=0;for(int j=0;j<4;j++)if(digs[x][j])z=add(z,sc(S[j],digs[x][j]));return z;}
 void gamma(int c){auto ell=[&](int z,int*E){int v=mu[c][conj[z]];E[0]=ad[mu[q][z]][mu[conj[q]][v]];E[1]=ad[z][v];};ell(1,e0);ell(q,e1);roots.clear();for(int x=0;x<q;x++)roots.push_back(x);for(int t=0;t<=q;t++){int c0,c1;if(t<q)c0=ad[e0[0]][mu[t][e1[0]]],c1=ad[e0[1]][mu[t][e1[1]]];else c0=e1[0],c1=e1[1];assert(c1);int x=mu[neg[c0]][inv[c1]];assert(find(roots.begin(),roots.end(),x)==roots.end());roots.push_back(x);}}
 bool rootfree(int a,int ap,int b,int bp){for(int t:roots){int x=ad[ad[mu[t][t]][mu[a][t]]][b],y=ad[mu[ap][t]][bp];if(norm[x]==norm[y])return false;}return true;}
 void run(int normc){int c=normrep[normc];gamma(c);uint64_t total=0,rf=0,tests=0;int found=0;for(int a=0;a<L;a++)for(int b=0;b<L;b++)for(int na=0;na<q;na++){int ap=normrep[na];int lim=(na?L:q-1);for(int z=0;z<lim;z++){int bp=(na?z:normrep[z+1]);total++;if(!rootfree(a,ap,b,bp))continue;rf++;
 auto S=makeS(a,ap,b,bp);bool ok=true;for(U v:proj){tests++;U tv=T(v,a,ap,b,bp);if(!independent(v,tv,apply(S,v),apply(S,tv))){ok=false;break;}}
 if(ok){found++;cout<<"FOUND q="<<q<<" normc="<<normc<<" c="<<c<<" A="<<a<<","<<ap<<" B="<<b<<","<<bp<<" ell="<<e0[0]<<","<<e0[1]<<" ; "<<e1[0]<<","<<e1[1]<<endl;if(found>=10)goto done;}
 }}done:cout<<"q="<<q<<" normc="<<normc<<" total="<<total<<" rootfree="<<rf<<" tests="<<tests<<" good="<<found<<endl;}
};
int main(int argc,char**argv){int p=atoi(argv[1]),e=argc>2?atoi(argv[2]):1,f=argc>3?atoi(argv[3]):0;Calc C(p,e,f);if(argc>4)C.run(atoi(argv[4]));else for(int n=2;n<C.q;n++)C.run(n);}
