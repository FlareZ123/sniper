// Untrusted finite-field polynomial-lattice row generator. A34.
// Output is used only after exact rational reconstruction and ideal checks.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <stdexcept>
#include <vector>
using namespace std;
using I=int64_t; using P=vector<I>; using Row=vector<P>;
static I MOD;
I norm(I x){x%=MOD; if(x<0)x+=MOD;return x;}
I prod(I a,I b){return a*b%MOD;}
I mpow(I a,I n){I v=1;while(n){if(n&1)v=prod(v,a);a=prod(a,a);n>>=1;}return v;}
I inv(I a){if(!a)throw runtime_error("zero scalar");return mpow(a,MOD-2);}
void trim(P& a){while(!a.empty()&&!a.back())a.pop_back();}
P constant(I x){x=norm(x);return x?P{x}:P{};}
P padd(P a,const P& b,I sc=1,int shift=0){if(b.empty()||!sc)return a;if(a.size()<b.size()+shift)a.resize(b.size()+shift);for(size_t i=0;i<b.size();i++){I v=a[i+shift]+prod(sc,b[i]);if(v>=MOD)v-=MOD;a[i+shift]=v;}trim(a);return a;}
P scale(P a,I s){if(!s)return {};for(auto& x:a)x=prod(x,s);return a;}
P mul(const P& a,const P& b){if(a.empty()||b.empty())return {};P c(a.size()+b.size()-1);for(size_t i=0;i<a.size();i++)if(a[i])for(size_t j=0;j<b.size();j++)if(b[j]){I v=c[i+j]+prod(a[i],b[j]);if(v>=MOD)v-=MOD;c[i+j]=v;}trim(c);return c;}
P power(P a,int n){P c={1};while(n){if(n&1)c=mul(c,a);n>>=1;if(n)a=mul(a,a);}return c;}
pair<P,P> qr(P a,const P& b){if(b.empty())throw runtime_error("zero divisor");if(a.size()<b.size())return {{},a};P q(a.size()-b.size()+1);I iv=inv(b.back());for(int i=(int)a.size()-(int)b.size();i>=0;i--){I c=prod(a[i+b.size()-1],iv);q[i]=c;if(c)for(size_t j=0;j<b.size();j++){I v=a[i+j]-prod(c,b[j]);if(v<0)v+=MOD;a[i+j]=v;}}trim(q);trim(a);return {q,a};}
P rem(P a,const P& b){return qr(move(a),b).second;}
P quot(P a,const P& b){return qr(move(a),b).first;}
P exquo(P a,const P& b){auto [q,r]=qr(move(a),b);if(!r.empty())throw runtime_error("nonexact division");return q;}
P inverse(P a,const P& b){a=rem(move(a),b);P r=b,s=a,u={},v={1};while(!s.empty()){auto [q,t]=qr(r,s);P w=padd(u,mul(q,v),MOD-1);r=move(s);s=move(t);u=move(v);v=move(w);}if(r.size()!=1)throw runtime_error("nonunit polynomial");return rem(scale(u,inv(r[0])),b);}
Row pmul(const Row& a,const Row& b){Row c(a.size()+b.size()-1);for(size_t i=0;i<a.size();i++)for(size_t j=0;j<b.size();j++)c[i+j]=padd(move(c[i+j]),mul(a[i],b[j]));return c;}
Row ppow(Row a,int n){Row c={{1}};for(int i=0;i<n;i++)c=pmul(c,a);return c;}
int jmin(int i,int u,int v){for(int j=0;;j++)if(max(u-j,0)+max(v-j,0)<=i)return j;}
pair<int,int> wd(const Row& r,int gn,int gd){pair<int,int> w={-1,-1};for(int i=0;i<(int)r.size();i++)if(!r[i].empty())w=max(w,{gd*((int)r[i].size()-1)+gn*i,i});if(w.second<0)throw runtime_error("zero row");return w;}
vector<Row> basis(int d,int h,int m,int u,int v){P A={0,1},q={MOD-1,1},M(17,1),N(16,1);Row f0={constant(-16),constant(-1),{1}},f1={inverse(mul(A,q),M),{1}},f3={scale(inverse(A,N),MOD-1),{1}};vector<int> fam;vector<P> ms;P all={1};if(h){fam.push_back(0);ms.push_back(power(q,h));}if(m){fam.push_back(1);ms.push_back(power(M,m));}if(max(u,v)){fam.push_back(2);ms.push_back(power(N,max(u,v)));}for(auto& x:ms)all=mul(all,x);vector<P> crt;for(auto& x:ms){P z=exquo(all,x);crt.push_back(mul(z,inverse(z,x)));}
 vector<P> qp(h+1),Mp(m+1),Np(max(u,v)+1);qp[0]=Mp[0]=Np[0]={1};for(int i=1;i<=h;i++)qp[i]=mul(qp[i-1],q);for(int i=1;i<=m;i++)Mp[i]=mul(Mp[i-1],M);for(int i=1;i<=max(u,v);i++)Np[i]=mul(Np[i-1],N);
 vector<Row> p0(h+1),p1(m+1),p3(v+1);p0[0]=p1[0]=p3[0]={{1}};for(int i=1;i<=h;i++)p0[i]=pmul(p0[i-1],f0);for(int i=1;i<=m;i++)p1[i]=pmul(p1[i-1],f1);for(int i=1;i<=v;i++)p3[i]=pmul(p3[i-1],f3);
 vector<Row> rows;for(int i=0;i<d;i++){int j=jmin(i,u,v),V=max(v-j,0);P lc=mul(mul(qp[max(h-i/2,0)],Mp[max(m-i,0)]),Np[j]);Row r(d);r[i]=lc;for(size_t g=0;g<fam.size();g++){int deg=0;const Row *z;if(fam[g]==0){int s=min(h,i/2);deg=2*s;z=&p0[s];}else if(fam[g]==1){int s=min(m,i);deg=s;z=&p1[s];}else{deg=V;z=&p3[V];}P factor=rem(mul(lc,crt[g]),all);for(int k=0;k<deg;k++)r[i-deg+k]=padd(move(r[i-deg+k]),rem(mul((*z)[k],factor),all));}
 for(int k=i-1;k>=0;k--){P z=quot(r[k],rows[k][k]);if(!z.empty())for(int l=0;l<=k;l++)r[l]=padd(move(r[l]),mul(z,rows[k][l]),MOD-1);}rows.push_back(move(r));}
 return rows;
}
vector<Row> reduce(vector<Row> rows,int gn,int gd){int n=rows.size();vector<pair<int,int>> w(n);for(int i=0;i<n;i++)w[i]=wd(rows[i],gn,gd);for(;;){vector<int> pos(n,-1);bool found=false;for(int idx=0;idx<n;idx++){int p=w[idx].second;if(pos[p]<0){pos[p]=idx;continue;}int i=idx,j=pos[p];if(w[i].first<w[j].first)swap(i,j);int ex=(int)rows[i][p].size()-(int)rows[j][p].size();if(ex<0)throw runtime_error("negative shift");I f=prod(rows[i][p].back(),inv(rows[j][p].back()));for(int k=0;k<n;k++)rows[i][k]=padd(move(rows[i][k]),rows[j][k],MOD-f,ex);auto nw=wd(rows[i],gn,gd);if(nw>=w[i])throw runtime_error("no descent");w[i]=nw;found=true;break;}if(!found)break;}
 sort(rows.begin(),rows.end(),[&](const Row& a,const Row& b){return wd(a,gn,gd)<wd(b,gn,gd);});for(auto& r:rows){auto [w,p]=wd(r,gn,gd);I z=inv(r[p].back());for(auto& a:r)a=scale(move(a),z);}return rows;}
int main(int argc,char**argv){ios::sync_with_stdio(false);cin.tie(nullptr);if(argc!=10)return 1;int d=stoi(argv[1]),h=stoi(argv[2]),m=stoi(argv[3]),u=stoi(argv[4]),v=stoi(argv[5]),gn=stoi(argv[6]),gd=stoi(argv[7]),tn=stoi(argv[8]),td=stoi(argv[9]);I p;while(cin>>p){try{MOD=p;auto rows=reduce(basis(d,h,m,u,v),gn,gd);vector<Row> out;for(auto& r:rows){auto [w,pos]=wd(r,gn,gd);if((I)w*td<(I)tn*gd)out.push_back(r);}cout<<p<<' '<<out.size()<<'\n';for(auto& r:out){auto [w,pos]=wd(r,gn,gd);cout<<w<<' '<<pos;for(auto& a:r){cout<<' '<<a.size();for(I x:a)cout<<' '<<x;}cout<<'\n';}cout.flush();}catch(const exception& e){cout<<p<<" -1\n";cout.flush();}}}
