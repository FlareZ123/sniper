// Weighted residual census. Compile in the same directory as the direct census.
#define main midpoint_census_main
#include "Width2EightMidpoint51.cpp"
#undef main
struct Pair{Key b,g;int n,m;};
void gendelta(int i,int left,Key b,Key g,const vector<pair<int,int>>& s,const Poly& p,vector<Pair>& out,int n,int m){if(i==(int)s.size()){if(left==0&&b<g){auto ib=p.find(b),ig=p.find(g);if(ib!=p.end()&&ig!=p.end()&&ib->second>0&&ig->second>0)out.push_back({b,g,n,m});}return;}auto [j,h]=s[i];for(int x=-(h/m);x<=h/n;x++){int y=h+m*x,z=h-n*x;if(y>15||z>15)continue;assert(y>=0&&z>=0);gendelta(i+1,left-x,b|(Key(y)<<(4*j)),g|(Key(z)<<(4*j)),s,p,out,n,m);}}
I power(int u,int k){I r=1;while(k--)r*=u;return r;}
struct Opt{I cap,cp,cq,cn,amt;int u,v;};
struct Weight{I cp,cq,cn;int u,v;double ratio;};
vector<Weight> ratios[9][9];
void initratios(){for(int n=1;n<8;n++)for(int m=1;n+m<=8;m++)if(gcd(n,m)==1){auto &v=ratios[n][m];for(int u=1;u<=64;u++)for(int w=1;w<=64;w++)if(gcd(u,w)==1 && min(u,w)<=16){I cp=n*power(u,n+m),cq=m*power(w,n+m),cn=(n+m)*power(u,n)*power(w,m);v.push_back({cp,cq,cn,u,w,(double)cp/(double)cq});}sort(v.begin(),v.end(),[](auto&a,auto&b){return a.ratio<b.ratio;});}}
Opt opt(I x,I y,int n,int m){if(x<=0||y<=0)return {};auto& v=ratios[n][m];double r=(double)x/(double)y;auto it=lower_bound(v.begin(),v.end(),r,[](const Weight& w,double r){return w.ratio<r;});Opt best{};int j=int(it-v.begin());for(int i=max(0,j-1);i<=min(j,(int)v.size()-1);i++){auto w=v[i];I amt=min(x/w.cp,y/w.cq),cap=amt*w.cn;if(cap>best.cap)best={cap,w.cp,w.cq,w.cn,amt,w.u,w.v};}return best;}
struct WTriple{Key a,b,g;int n,m,u,v;I q;};
struct WNeg{Key a;vector<Pair> p;long double cap;};
bool weighted(const Poly& raw,int d,int mode,vector<WTriple>& cert){I g=0;for(auto [e,c]:raw)g=gcd128(g,c);assert(g>0);Poly p,cur;I D=I(1000000000000000000LL)*1000;for(auto [e,c]:raw){p[e]=c/g;assert(p[e]<((I(1)<<120)/D)&&p[e]>-((I(1)<<120)/D));cur[e]=D*p[e];}vector<WNeg> ng;
 for(auto [e,c]:p)if(c<0){WNeg z{e,{},0};vector<pair<int,int>> s;for(int i=0;i<K;i++){int x=(e>>(4*i))&15;if(x)s.emplace_back(i,x);}for(int n=1;n<d;n++)for(int m=1;n+m<=d;m++)if(std::gcd(n,m)==1)gendelta(0,0,0,0,s,p,z.p,n,m);if(z.p.empty())return false;for(auto t:z.p){double x=(double)cur[t.b],y=(double)cur[t.g];double cap=t.n==t.m?2*sqrt(x*y):(t.n+t.m)*pow(x/t.n,double(t.n)/(t.n+t.m))*pow(y/t.m,double(t.m)/(t.n+t.m));z.cap+=cap/(-(long double)cur[e]);}ng.push_back(move(z));}
 sort(ng.begin(),ng.end(),[&](auto& x,auto& y){int sx=support(x.a),sy=support(y.a);if(sx!=sy)return sx<sy;if(mode==1&&x.p.size()!=y.p.size())return x.p.size()<y.p.size();if(x.cap!=y.cap)return x.cap<y.cap;return x.a<y.a;});cert.clear();
 for(auto& z:ng){while(cur[z.a]<0){Opt o{};Pair best{};for(auto t:z.p){double x=(double)cur[t.b],y=(double)cur[t.g];if(x<=0||y<=0)continue;double upper=t.n==t.m?2*sqrt(x*y):(t.n+t.m)*pow(x/t.n,double(t.n)/(t.n+t.m))*pow(y/t.m,double(t.m)/(t.n+t.m));if(upper<(double)o.cap*0.999999)continue;auto v=opt(cur[t.b],cur[t.g],t.n,t.m);if(v.cap>o.cap){o=v;best=t;}}if(!o.cap)return false;I q=min(o.amt,(-cur[z.a]+o.cn-1)/o.cn);assert(q>0);cur[z.a]+=q*o.cn;cur[best.b]-=q*o.cp;cur[best.g]-=q*o.cq;cert.push_back({z.a,best.b,best.g,best.n,best.m,o.u,o.v,q});}}
 // Independent exact replay from original coefficients.
 for(auto [e,c]:p)cur[e]=D*c;
 for(auto t:cert){assert(t.q>0&&t.n>0&&t.m>0&&t.u>0&&t.v>0&&t.b!=t.g);for(int i=0;i<K;i++)assert(t.n*((t.b>>(4*i))&15)+t.m*((t.g>>(4*i))&15)==(t.n+t.m)*((t.a>>(4*i))&15));cur[t.a]+=t.q*(t.n+t.m)*power(t.u,t.n)*power(t.v,t.m);cur[t.b]-=t.q*t.n*power(t.u,t.n+t.m);cur[t.g]-=t.q*t.m*power(t.v,t.n+t.m);}
 for(auto [e,c]:cur)assert(c>=0);return true;}
int main(int argc,char**argv){int first=argc>1?atoi(argv[1]):0,last=argc>2?atoi(argv[2]):750;string digits=argc>3?argv[3]:"12345678";
 fac[0]=1;stir[0][0]=1;for(int i=1;i<=a;i++){fac[i]=fac[i-1]*i;for(int j=1;j<=i;j++)stir[i][j]=stir[i-1][j-1]-(i-1)*stir[i-1][j];}for(int i=0;i<=a;i++){binom[i][0]=binom[i][i]=1;for(int j=1;j<i;j++)binom[i][j]=binom[i-1][j]+binom[i-1][j-1];}
 initratios();vector<Ty> v;paths(0,0,v);reps.assign(R.begin(),R.end());assert(reps.size()==750&&first>=0&&first<=last&&last<=750);
 for(int i=first;i<last;i++){ts=reps[i];assert(ts.front()==Ty(0,0));ts.erase(ts.begin());K=ts.size();M.assign(K,0);assert(K<=15);Poly p;polys(0,0,DP(),p);vector<Poly> h(a+1);for(auto [e,c]:p)if(c)h[deg(e)][e]=c;p.clear();cout<<"PATH "<<i<<" types "<<K<<" ";for(auto [l,r]:ts)cout<<l<<r<<",";cout<<" ";bool ok=true;long long cnt=0;for(int d=1;d<=a;d++){if(digits.find(char('0'+d))==string::npos)continue;Poly q=move(h[d]);vector<Triple> tr;vector<WTriple> wt;if(midpoint(q,d,0,tr)||midpoint(q,d,1,tr)){cnt+=tr.size();cout<<d<<":M0,"<<tr.size()<<" ";}else if(weighted(q,d,0,wt)||weighted(q,d,1,wt)){cnt+=wt.size();cout<<d<<":W"<<wt.size()<<" ";}else{cout<<d<<":FAIL ";ok=false;}cout.flush();}cout<<(ok?"PASS":"PARTIAL")<<" triples="<<cnt<<endl;}
}
