// Exact restricted-sum pattern enumeration and anchored hyperplane refinement.
#include <bits/stdc++.h>
using namespace std; using I=long long; using W=__int128_t; using V=vector<I>;using M=vector<V>;
I ck(W x){if(x<LLONG_MIN+1||x>LLONG_MAX)throw runtime_error("int64 overflow");return (I)x;}
int piv(const V&a){for(int j=0;j<(int)a.size();j++)if(a[j])return j;return -1;}
V norm(V a,bool sign=true){I g=0;for(I x:a)g=gcd(g,abs(x));if(!g)return {};if(sign&&a[piv(a)]<0)g=-g;for(auto&x:a)x/=g;return a;}
V elim(const V&a,const V&b,int j,bool orient=true){int n=a.size();vector<W> v(n);W g=0;for(int k=0;k<n;k++){v[k]=(W)b[j]*a[k]-(W)a[j]*b[k];W u=v[k];if(u<0)u=-u;while(u){W z=g%u;g=u;u=z;}}if(!g)return {};int s=1;if(orient){for(W x:v)if(x){s=x>0?1:-1;break;}}else if(b[j]<0)s=-1;V r(n);for(int k=0;k<n;k++)r[k]=ck(s*(v[k]/g));return r;}
V reduce(V a,const M&R,bool orient=true){for(auto&b:R){int j=piv(b);if(a[j]){a=elim(a,b,j,orient);if(a.empty())return a;}}return norm(move(a),orient);}
bool add(M&R,V a){a=reduce(move(a),R);if(a.empty())return false;int j=piv(a);for(auto&b:R)if(b[j])b=elim(b,a,j);R.insert(lower_bound(R.begin(),R.end(),j,[](const V&v,int x){return piv(v)<x;}),move(a));return true;}
V freecols(const M&R,int n){V f;int i=0;for(int j=0;j<n;j++)if(i<(int)R.size()&&piv(R[i])==j)i++;else f.push_back(j);return f;}
W dot(const V&a,const V&b){W r=0;for(int j=0;j<(int)a.size();j++){W u;if(__builtin_add_overflow(r,(W)a[j]*b[j],&u))throw runtime_error("dot overflow");r=u;}return r;}
V plusv(const V&a,const V&b,int c=1){V r(a.size());for(int j=0;j<(int)a.size();j++)r[j]=ck((W)a[j]+(W)c*b[j]);return r;}
V scale(V a,int c){for(auto&x:a)x=ck((W)x*c);return a;}
I lcmck(I a,I b){return ck((W)(a/gcd(a,b))*b);}
// All returned kernel rows have a common positive multiplier.
M kernel(const M&R,int n){V f=freecols(R,n);int d=f.size();M K(n,V(d));I L=1;for(auto&r:R)L=lcmck(L,r[piv(r)]);for(int j=0;j<d;j++)K[f[j]][j]=L;for(auto&r:R){int i=piv(r);for(int j=0;j<d;j++)K[i][j]=ck(-(W)r[f[j]]*(L/r[i]));}return K;}
V project(const V&a,const M&K){int d=K[0].size();V v(d);for(int i=0;i<(int)a.size();i++)if(a[i])for(int j=0;j<d;j++)v[j]=ck((W)v[j]+(W)a[i]*K[i][j]);return v;}
V ray(const M&R,int d){if((int)R.size()!=d-1)return {};auto K=kernel(R,d);V z(d);for(int i=0;i<d;i++)z[i]=K[i][0];return z;}
struct VH{size_t operator()(const V&a)const{size_t h=0x9e3779b9;for(I x:a)h^=hash<I>{}(x)+0x9e3779b9+(h<<6)+(h>>2);return h;}};
struct MH{size_t operator()(const M&a)const{size_t h=0x7f4a7c15;for(auto&v:a)h^=VH{}(v)+0x9e3779b9+(h<<6)+(h>>2);return h;}};
// Exact strict cone feasibility. Includes every coordinate positivity row.
// A z>=0 is pointed; all rows strictly feasible iff extreme rays cover every row.
V positive(M A,int d){if(!d)return {};for(int j=0;j<d;j++){V z(d);z[j]=1;A.push_back(z);}unordered_set<V,VH> seen;M B;V ones(d,1);bool one=true;for(auto&a:A){a=norm(move(a),false);if(a.empty()||none_of(a.begin(),a.end(),[](I x){return x>0;}))return {};if(dot(a,ones)<=0)one=false;if(all_of(a.begin(),a.end(),[](I x){return x>=0;}))continue;if(seen.insert(a).second)B.push_back(move(a));}if(one)return ones;for(int j=0;j<d;j++){V z(d);z[j]=1;B.push_back(z);}int m=B.size();vector<int> cover(m);int nc=0;V out(d);M R;function<void(int)>rec=[&](int k){if(nc==m)return;if((int)R.size()==d-1){V z=ray(R,d);if(z.empty())return;int sign=0;vector<W> val(m);for(int i=0;i<m;i++){val[i]=dot(B[i],z);if(val[i]){int s=val[i]>0?1:-1;if(sign&&s!=sign)return;sign=s;}}if(!sign)return;bool fresh=false;for(int i=0;i<m;i++)if(val[i]&&!cover[i]){cover[i]=1;nc++;fresh=true;}if(fresh)for(int j=0;j<d;j++)out[j]=ck((W)out[j]+(W)sign*z[j]);return;}int need=d-1-R.size();for(int i=k;i<=m-need&&nc<m;i++){M old=R;if(add(R,B[i]))rec(i+1);R=move(old);}};rec(0);if(nc!=m)return {};for(auto&a:B)if(dot(a,out)<=0)throw runtime_error("positive error");return out;}
M constraints(const M&P,int n){M A;for(int i=0;i<n;i++){V z(n);z[i]=1;A.push_back(z);}for(int i=1;i<(int)P.size();i++)A.push_back(plusv(P[i],P[i-1],-1));return A;}
V feasible(const M&R,const M&A,int n){if((int)R.size()>=n)return {};M K=kernel(R,n),B;for(auto&v:A)B.push_back(project(v,K));return positive(move(B),n-R.size());}
// Cheap feasibility screen: every strict inequality must have a positive free coordinate.
bool cheap(const M&R,const M&A,int n){if((int)R.size()>=n)return false;M K=kernel(R,n);for(auto&v:K)if(none_of(v.begin(),v.end(),[](I x){return x>0;}))return false;for(auto&v:A){V b=project(v,K);if(none_of(b.begin(),b.end(),[](I x){return x>0;}))return false;}return true;}
// Agent8: exact finite ordinary-cross-palette census, then recursive equality strata.
// Arithmetic/cone core above copied from Agent12 blob 1697af2ed9ec01ff4ff3ae6411f1acaf1f2b (see repository history).
using Num=long long;using NVec=vector<Num>;
struct MixCand{NVec labels,even;int oddsize;};
bool disjv(const NVec&a,const NVec&b){size_t i=0,j=0;while(i<a.size()&&j<b.size()){if(a[i]==b[j])return false;if(a[i]<b[j])i++;else j++;}return true;}
NVec univ(const NVec&a,const NVec&b){NVec r;set_union(a.begin(),a.end(),b.begin(),b.end(),back_inserter(r));return r;}
void uniqv(NVec&v){sort(v.begin(),v.end());v.erase(unique(v.begin(),v.end()),v.end());}
NVec restr(const NVec&a){NVec r;for(int i=0;i<(int)a.size();i++)for(int j=0;j<i;j++)r.push_back(a[i]+a[j]);uniqv(r);return r;}
long long npals=0,ncand=0,nodesmix=0,highest=0;
bool oddcheck(NVec Q,int Emax=13,bool verbose=false){uniqv(Q);if(Q.size()<9)return false;Num mn=Q[0];for(auto&x:Q)x-=mn;Num g=0;for(auto x:Q)g=gcd(g,x);for(auto&x:Q)x/=g;static set<NVec>done;if(!done.insert(Q).second)return false;++npals;
 NVec Q4=Q;for(auto&x:Q4)x*=4;vector<MixCand> cs;
 for(int pi=0;pi+8<(int)Q.size();pi++){Num p0=Q[pi];NVec D;for(int j=pi;j<(int)Q.size();j++)D.push_back(Q[j]-p0);int n=D.size();vector<unsigned> adj(n);for(int i=0;i<n;i++)for(int j=0;j<n;j++)if(binary_search(D.begin(),D.end(),D[i]+D[j]))adj[i]|=1u<<j;
  for(int a=4;a<=5;a++){int b=10-a;for(unsigned X=1;X<(1u<<n);X+=2){if(__builtin_popcount(X)!=a)continue;unsigned Y= (1u<<n)-1;for(int i=0;i<n;i++)if(X>>i&1)Y&=adj[i];if(__builtin_popcount(Y)<b)continue;NVec A;for(int i=0;i<n;i++)if(X>>i&1)A.push_back(D[i]);NVec RA=restr(A);if(RA.size()>Emax)continue;
   for(unsigned Z=Y;Z;Z=(Z-1)&Y){if(!(Z&1)||__builtin_popcount(Z)!=b||(a==b&&X>Z))continue;NVec B;for(int j=0;j<n;j++)if(Z>>j&1)B.push_back(D[j]);NVec RB=restr(B);if(RB.size()>Emax)continue;NVec C;for(auto x:A)for(auto y:B)C.push_back(x+y+p0);uniqv(C);int os=C.size();
    for(Num ra:RA)for(Num rb:RB){Num x0=2*p0+rb-ra,y0=2*p0+ra-rb;NVec LA,LB,EA,EB;for(Num x:A)LA.push_back(x0+4*x);for(Num y:B)LB.push_back(y0+4*y);if(!disjv(LA,LB))continue;for(Num x:RA)EA.push_back(2*x0+4*x);for(Num y:RB)EB.push_back(2*y0+4*y);NVec E=univ(EA,EB);if(E.size()>Emax||!disjv(E,Q4))continue;cs.push_back({univ(LA,LB),move(E),os});}
   }
  }}
 }
 sort(cs.begin(),cs.end(),[](auto&a,auto&b){return tie(a.even,a.labels)<tie(b.even,b.labels);});cs.erase(unique(cs.begin(),cs.end(),[](auto&a,auto&b){return a.even==b.even&&a.labels==b.labels;}),cs.end());ncand+=cs.size();highest=max(highest,(long long)cs.size());if(verbose)cerr<<"Q="<<Q.size()<<" candidates="<<cs.size()<<"\n";
 vector<int> sol;NVec Efinal;
 function<bool(const NVec&,const NVec&,int,int)> search=[&](const NVec&L,const NVec&E,int from,int need){nodesmix++;if(!need){Efinal=E;return true;}for(int i=from;i+need<=(int)cs.size();i++){auto&c=cs[i];if(!disjv(L,c.labels))continue;NVec E2=univ(E,c.even);if(E2.size()>Emax)continue;sol.push_back(i);if(search(univ(L,c.labels),E2,i+1,need-1))return true;sol.pop_back();}return false;};
 if(search({}, {},0,4)){cout<<"FOUND Q=";for(auto x:Q)cout<<x<<",";cout<<" E=";for(auto x:Efinal)cout<<x<<",";cout<<"\n";for(int i:sol){for(auto x:cs[i].labels)cout<<x<<",";cout<<"\n";}return true;}return false;
}
M canon(const M&F){int d=F[0].size(),n=F.size()-1;M R;for(int j=0;j<d;j++){V z(n);for(int i=0;i<n;i++)z[i]=F[i+1][j]-F[i][j];add(R,z);}int k=R.size();I L=1;for(auto&r:R)L=lcmck(L,r[piv(r)]);M P(n+1,V(k));I g=0;for(int j=0;j<k;j++){I m=L/R[j][piv(R[j])];for(int i=0;i<n;i++){P[i+1][j]=ck((W)P[i][j]+(W)m*R[j][i]);g=gcd(g,abs(P[i+1][j]));}}for(auto&v:P)for(auto&x:v)x/=g;return P;}
set<M> anchors[14];int A,B,S=13;long long calls=0,finals=0;map<pair<int,int>,long long>hist;
M pad(const M&A,int n){M B=A;for(auto&v:B)v.resize(n);return B;}
void extend(int a,int b,M X,M Y,M P,M R){int dim=a+b-2;if(a==A&&b==B){finals++;hist[{P.size(),dim-R.size()}]++;M K=kernel(R,dim),F;for(auto&v:P)F.push_back(project(v,K));anchors[P.size()].insert(canon(F));return;}bool left=a<A&&(a<=b||b==B);int n=dim+1;X=pad(X,n);Y=pad(Y,n);P=pad(P,n);R=pad(R,n);M& U=left?X:Y;M& Vv=left?Y:X;V z=U.back();z[n-1]=1;U.push_back(z);M N;for(auto&v:Vv)N.push_back(plusv(z,v));int bound=S-(A-a+B-b-1);M C=constraints(P,n),Q;int p=P.size(),q=N.size();function<void(int,int)> merge=[&](int i,int j){calls++;if((int)Q.size()+max(p-i,q-j)>bound)return;if(i==p||j==q){int old=Q.size();while(i<p)Q.push_back(P[i++]);while(j<q)Q.push_back(N[j++]);if((int)Q.size()<=bound){M D=constraints(Q,n);auto w=feasible(R,D,n);if(!w.empty())extend(a+left,b+!left,X,Y,Q,R);}Q.resize(old);return;}V f=plusv(N[j],P[i],-1);V red=reduce(f,R,false);bool pos=false,neg=false;for(I z:red){pos|=z>0;neg|=z<0;}if(!pos&&!neg){Q.push_back(P[i]);merge(i+1,j+1);Q.pop_back();return;}if(pos&&neg){M old=R;add(R,f);if(cheap(R,C,n)){Q.push_back(P[i]);merge(i+1,j+1);Q.pop_back();}R=move(old);}if(pos){C.push_back(f);Q.push_back(P[i]);merge(i+1,j);Q.pop_back();C.pop_back();}if(neg){C.push_back(scale(f,-1));Q.push_back(N[j]);merge(i,j+1);Q.pop_back();C.pop_back();}};merge(0,0);}
struct SymCand{M labels,even;};
void uniqm(M&a){sort(a.begin(),a.end());a.erase(unique(a.begin(),a.end()),a.end());}
M restrm(const M&a){M r;for(int i=0;i<(int)a.size();i++)for(int j=0;j<i;j++)r.push_back(plusv(a[i],a[j]));uniqm(r);return r;}
M univm(const M&a,const M&b){M r;set_union(a.begin(),a.end(),b.begin(),b.end(),back_inserter(r));return r;}
bool disjm(const M&a,const M&b){size_t i=0,j=0;while(i<a.size()&&j<b.size()){if(a[i]==b[j])return false;if(a[i]<b[j])i++;else j++;}return true;}
set<M> seen[6];long long hs[6]={},nsyms[6]={},nfeas[6]={},nsymnodes=0;
bool symbolic(const M&P,int top=0){int d=P[0].size();if(!seen[d].insert(P).second)return false;if(d==1){NVec Q;for(auto&v:P)Q.push_back(v[0]);return oddcheck(Q);}
 auto C=constraints(P,d);if(!feasible({},C,d).size())throw runtime_error("empty cone");
 set<V> crit,evens,ps;auto ins=[&](V f){bool pos=false,neg=false;for(auto x:f){pos|=x>0;neg|=x<0;}if(pos&&neg)crit.insert(norm(move(f)));};
 for(auto&a:P)for(auto&b:P)ps.insert(plusv(a,b));for(auto i=ps.begin();i!=ps.end();i++)for(auto j=ps.begin();j!=i;j++)ins(plusv(*i,*j,-1));
 M Q4;for(auto&v:P)Q4.push_back(scale(v,4));uniqm(Q4);vector<SymCand> cs;
 for(int pi=0;pi+8<(int)P.size();pi++){V p0=P[pi];M D;for(int j=pi;j<(int)P.size();j++)D.push_back(plusv(P[j],p0,-1));set<V> DS(D.begin(),D.end());int n=D.size();vector<unsigned> adj(n);for(int i=0;i<n;i++)for(int j=0;j<n;j++)if(DS.count(plusv(D[i],D[j])))adj[i]|=1u<<j;
 for(int a=4;a<=5;a++){int b=10-a;for(unsigned X=1;X<(1u<<n);X+=2){if(__builtin_popcount(X)!=a)continue;unsigned Y=(1u<<n)-1;for(int i=0;i<n;i++)if(X>>i&1)Y&=adj[i];if(__builtin_popcount(Y)<b)continue;M AA;for(int i=0;i<n;i++)if(X>>i&1)AA.push_back(D[i]);M RA=restrm(AA);
 for(unsigned Z=Y;Z;Z=(Z-1)&Y){if(!(Z&1)||__builtin_popcount(Z)!=b||(a==b&&X>Z))continue;M BB;for(int j=0;j<n;j++)if(Z>>j&1)BB.push_back(D[j]);M RB=restrm(BB);for(auto&ra:RA)for(auto&rb:RB){V x0=plusv(scale(p0,2),plusv(rb,ra,-1)),y0=plusv(scale(p0,2),plusv(ra,rb,-1));M EA,EB,LA,LB;for(auto&r:RA)EA.push_back(plusv(scale(x0,2),scale(r,4)));for(auto&r:RB)EB.push_back(plusv(scale(y0,2),scale(r,4)));uniqm(EA);uniqm(EB);M E=univm(EA,EB);for(auto&v:E)evens.insert(v);if(E.size()>13||!disjm(E,Q4))continue;for(auto&v:AA)LA.push_back(plusv(x0,scale(v,4)));for(auto&v:BB)LB.push_back(plusv(y0,scale(v,4)));uniqm(LA);uniqm(LB);if(!disjm(LA,LB))continue;cs.push_back({univm(LA,LB),move(E)});}
 }}}}
 sort(cs.begin(),cs.end(),[](auto&a,auto&b){return tie(a.even,a.labels)<tie(b.even,b.labels);});cs.erase(unique(cs.begin(),cs.end(),[](auto&a,auto&b){return a.even==b.even&&a.labels==b.labels;}),cs.end());nsyms[d]+=cs.size();vector<int> sol;function<bool(const M&,const M&,int,int)> search=[&](const M&L,const M&E,int from,int need){nsymnodes++;if(!need)return true;for(int i=from;i+need<=(int)cs.size();i++){auto&c=cs[i];if(!disjm(L,c.labels))continue;M E2=univm(E,c.even);if(E2.size()>13)continue;sol.push_back(i);if(search(univm(L,c.labels),E2,i+1,need-1))return true;sol.pop_back();}return false;};if(search({}, {},0,4)){cout<<"FOUND GENERIC DIM "<<d<<"\n";for(auto&v:P){for(auto x:v)cout<<x<<",";cout<<";";}cout<<"\n";for(int i:sol){for(auto&v:cs[i].labels){for(auto x:v)cout<<x<<",";cout<<";";}cout<<"\n";}return true;}
 for(auto i=evens.begin();i!=evens.end();i++)for(auto j=evens.begin();j!=i;j++)ins(plusv(*i,*j,-1));hs[d]+=crit.size();
 for(auto&f:crit){M R{f};if(!cheap(R,C,d)||feasible(R,C,d).empty())continue;nfeas[d]++;M K=kernel(R,d),F;for(auto&v:P)F.push_back(project(v,K));if(symbolic(canon(F)))return true;}
 return false;
}
void padding(const M&F,int k,set<M>&out){int n=F.size(),d=F[0].size();M H=pad(F,d+k),P;function<void(int,int)> rec=[&](int i,int j){if(i==n&&j==k){out.insert(canon(P));return;}if(i<n){P.push_back(H[i]);rec(i+1,j);P.pop_back();}if(j<k){V z(d+k);z[d+j]=1;P.push_back(z);rec(i,j+1);P.pop_back();}};rec(0,0);}
int main(int argc,char**argv){int u=argc>1?atoi(argv[1]):12,first=argc>2?atoi(argv[2]):0,last=argc>3?atoi(argv[3]):100000;for(A=4;A<=5;A++){B=10-A;extend(1,1,{{}},{{}},{{}},{});}for(int i=9;i<=13;i++){map<int,int>dims;for(auto&F:anchors[i])dims[F[0].size()]++;cerr<<"anchor "<<i<<" shapes="<<anchors[i].size();for(auto[k,n]:dims)cerr<<" d"<<k<<":"<<n;cerr<<"\n";}
 set<M> P;for(auto&F:anchors[u])padding(F,13-u,P);cerr<<"padded="<<P.size()<<"\n";int idx=0;for(auto&F:P){if(idx>=first&&idx<last){if(symbolic(F,1)){cout<<"FOUND top="<<idx<<"\n";return 0;}if(idx%25==0){cerr<<"top="<<idx<<" ";for(int d=1;d<6;d++)cerr<<"d"<<d<<":"<<seen[d].size()<<"/"<<nfeas[d]<<" ";cerr<<"\n";}}idx++;}
 cout<<"NO u="<<u<<" first="<<first<<" last="<<min(last,idx)<<" padded="<<P.size();for(int d=1;d<6;d++)cout<<" d"<<d<<":"<<seen[d].size()<<"/"<<hs[d]<<"/"<<nfeas[d]<<"/"<<nsyms[d];cout<<" scalar="<<npals<<"/"<<ncand<<"/"<<nodesmix<<" symnodes="<<nsymnodes<<"\n";
}
