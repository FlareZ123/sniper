#include "OcticJet12.cpp"
int aa(int d){return d==17?0:1;}int bb(int d){return d==17?1:d;}
int eval(const Jet&J,const Row&v,int d,int u,int der=0){int z=0;for(int i=0;i<VARS;i++){auto[j,h]=J.vars[i];int e=B-j;if(e<der)continue;int f=1;for(int q=0;q<der;q++)f=m(f*(e-q));z+=v[i]*pw[aa(d)][j-h]*pw[bb(d)][h]*pw[u][e-der]*f;}return m(z);}
struct Dir{array<int,B>pr,den;vector<pair<int,int>>groups;Basis bad;Dir(int k):bad(k){}};
struct Ex{const Jet&J;vector<Row>C;int k;vector<Dir>D;int r[18][B][28]{};Ex(const Jet&J,vector<Row>C0):J(J),C(move(C0)),k(C.size()){for(int d=0;d<18;d++){D.emplace_back(k);auto&t=D.back();int cnt[17]={};for(int i=0;i<B;i++){t.pr[i]=m(aa(d)*x(J.s[i])+bb(d)*y(J.s[i]));cnt[t.pr[i]]++;}for(int i=0;i<B;i++){int f=1;for(int j=0;j<B;j++)if(i!=j)f=m(f*(t.pr[i]-t.pr[j]));t.den[i]=f;if(f)for(int c=0;c<k;c++)r[d][i][c]=m(-eval(J,C[c],d,t.pr[i])*iv[f]);}for(int u=0;u<17;u++)if(cnt[u]>1){t.groups.push_back({u,cnt[u]});for(int der=0;der<cnt[u]-1;der++){Row a{};for(int c=0;c<k;c++)a[c]=eval(J,C[c],d,u,der);t.bad.add(a);}}}}
 int dot(const Row&a,const Row&v){int z=0;for(int c=0;c<k;c++)z+=a[c]*v[c];return m(z);}
 U allowed(const Row&v){U s=(1u<<18)-1;for(int d=0;d<18;d++)for(int i=0;i<k;i++)if(D[d].bad.used[i]&&dot(D[d].bad.R[i],v)){s&=~(1u<<d);break;}return s;}
 void slopes(const Row&v,int R[18][B]){for(int d=0;d<18;d++)for(int i=0;i<B;i++){int z=0;for(int c=0;c<k;c++)z+=r[d][i][c]*v[c];R[d][i]=m(z);}}
};
template<class F> void projective(const Basis&b,F f){int k=b.n;vector<Row>ker;for(int i=0;i<k;i++)if(!b.used[i]){Row v{};v[i]=1;for(int j=k-1;j>=0;j--)if(b.used[j]){int z=0;for(int l=j+1;l<k;l++)z+=b.R[j][l]*v[l];v[j]=m(-z);}ker.push_back(v);}int n=ker.size();for(int i=0;i<n;i++){Row v=ker[i];auto rec=[&](auto&&self,int j)->void{if(j==n){f(v);return;}for(int c=0;c<17;c++){self(self,j+1);for(int l=0;l<k;l++)v[l]=m(v[l]+ker[j][l]);}};rec(rec,i+1);}}
