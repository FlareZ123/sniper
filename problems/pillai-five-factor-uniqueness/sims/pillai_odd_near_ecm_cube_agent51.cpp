
#include <bits/stdc++.h>
#include <gmpxx.h>
#include <omp.h>
using namespace std; using G=mpz_class; using L=uint64_t;
struct T{L p[4],A,B,a,q;};
G gcdg(const G&a,const G&b){G g;mpz_gcd(g.get_mpz_t(),a.get_mpz_t(),b.get_mpz_t());return g;}
G inv(const G&a,const G&m){G r;if(!mpz_invert(r.get_mpz_t(),a.get_mpz_t(),m.get_mpz_t()))throw runtime_error("inverse");return r;}
G mod(const G&a,const G&m){G r;mpz_mod(r.get_mpz_t(),a.get_mpz_t(),m.get_mpz_t());return r;}
G sqrtg(const G&a){G r;mpz_sqrt(r.get_mpz_t(),a.get_mpz_t());return r;}
G cbrtg(const G&a){G r;mpz_root(r.get_mpz_t(),a.get_mpz_t(),3);return r;}
G powm(const G&a,const G&b,const G&m){G r;mpz_powm(r.get_mpz_t(),a.get_mpz_t(),b.get_mpz_t(),m.get_mpz_t());return r;}
G ceildiv(const G&a,const G&b){G r;mpz_cdiv_q(r.get_mpz_t(),a.get_mpz_t(),b.get_mpz_t());return r;}
vector<unsigned> ps;void init(){vector<bool>s(1000001,true);s[0]=s[1]=false;for(unsigned p=2;p<s.size();p++)if(s[p]){ps.push_back(p);if(p<=1000000/p)for(unsigned j=p*p;j<s.size();j+=p)s[j]=false;}}

L ECM_B1=2000,ECM_B2=50000,ECM_CURVES=8,RHO_STEPS=15000,SEED_SALT=0;
struct F{
 L seed,budget;
 L rng(){seed^=seed<<13;seed^=seed>>7;seed^=seed<<17;return seed;}
 bool spend(L x=1){if(budget<x){budget=0;return false;}budget-=x;return true;}
 G rho(const G&n){L remaining=min(budget,RHO_STEPS);auto use=[&](){if(!remaining)return false;--remaining;return spend();};
  for(int attempt=0;attempt<3&&remaining;attempt++){
   G y=G(rng())%(n-1)+1,c=G(rng())%(n-1)+1,x,ys,z=1,g=1,tmp;L r=1;
   auto f=[&](G&v){v=(v*v+c)%n;};
   while(g==1&&remaining){x=y;for(L i=0;i<r;i++){if(!use())return 0;f(y);}
     for(L k=0;k<r&&g==1;k+=64){ys=y;z=1;for(L j=0;j<min(64UL,r-k);j++){if(!use())return 0;f(y);tmp=x-y;if(tmp<0)tmp=-tmp;z=(z*tmp)%n;}g=gcdg(z,n);}
     if(r>remaining+1)break;r*=2;
   }if(g==n){do{if(!use())return 0;f(ys);g=gcdg(x-ys,n);}while(g==1);}
   if(g>1&&g<n&&n%g==0)return g;
  }return 0;
 }
 struct Pt{G x,z;};
 struct Curve {
  const G& n; G a24; F& owner;
  Pt dbl(const Pt&p){if(!owner.spend())throw 0;
   G u=mod((p.x+p.z)*(p.x+p.z),n),v=mod((p.x-p.z)*(p.x-p.z),n),t=u-v;
   return {mod(u*v,n),mod(t*(v+a24*t),n)};
  }
  Pt add(const Pt&p,const Pt&q,const Pt&diff){if(!owner.spend())throw 0;
   G u=mod((p.x+p.z)*(q.x-q.z),n),v=mod((p.x-p.z)*(q.x+q.z),n);
   return {mod((u+v)*(u+v)*diff.z,n),mod((u-v)*(u-v)*diff.x,n)};
  }
  Pt mul(const Pt&p,L k){if(!k)return {1,0};if(k==1)return p;
   Pt a=p,b=dbl(p);int bit=63-__builtin_clzll(k);
   for(--bit;bit>=0;--bit){Pt s=add(a,b,p);if((k>>bit)&1){a=s;b=dbl(b);}else{b=s;a=dbl(a);}}
   return a;
  }
 };
 G ecm(const G&n){
  for(L trial=0;trial<ECM_CURVES&&budget;trial++){
   G sigma=G(rng())%(n-6)+6,u=mod(sigma*sigma-5,n),v=mod(4*sigma,n),u3=mod(u*u*u,n),v3=mod(v*v*v,n);
   G den=mod(16*u3*v,n),g=gcdg(den,n);if(g>1&&g<n)return g;if(g!=1)continue;
   G a24=mod((v-u)*(v-u)*(v-u)*(3*u+v)*inv(den,n),n);
   Curve cv{n,a24,*this};Pt Q{u3,v3};
   try{
    // Stage 1, each prime power up to B1.
    bool failed=false;
    for(L p:ps){if(p>ECM_B1)break;L k=p;while(k<=ECM_B1/p)k*=p;
     Q=cv.mul(Q,k);g=gcdg(Q.z,n);if(g>1&&g<n)return g;if(g==n){failed=true;break;}
    }
    if(failed||ECM_B2<=ECM_B1)continue;
    // Stage 2: p=mD+-j, 1<=j<=D/2, gcd(j,D)=1.
    constexpr L D=210;
    vector<Pt> baby(D/2+1);
    for(L j=1;j<=D/2;j++)if(gcd(j,D)==1)baby[j]=cv.mul(Q,j);
    Pt step=cv.mul(Q,D),prev=step,cur=cv.dbl(step);L mcur=2;
    vector<G> batch;G prod=1;
    auto flush=[&]()->G{
      G g=gcdg(prod,n);if(g>1&&g<n)return g;
      if(g==n)for(auto&z:batch){G h=gcdg(z,n);if(h>1&&h<n)return h;}
      batch.clear();prod=1;return 0;
    };
    for(L p:ps){if(p<=ECM_B1)continue;if(p>ECM_B2)break;
      L m=(p+D/2)/D,j=p>m*D?p-m*D:m*D-p;if(!m||!j||gcd(j,D)!=1)continue;
      while(mcur<m){Pt z=cv.add(cur,step,prev);prev=cur;cur=z;++mcur;}
      const Pt& giant=m==1?step:cur;
      if(!spend())throw 0;
      G z=mod(giant.x*baby[j].z-baby[j].x*giant.z,n);
      prod=mod(prod*z,n);batch.push_back(z);
      if(batch.size()==64){G f=flush();if(f>1)return f;}
    }
    if(!batch.empty()){G f=flush();if(f>1)return f;}
   }catch(int){return 0;}
  }return 0;
 }
 bool cert(const G&n,int depth){
  if(n<=1000000)return n>=2&&binary_search(ps.begin(),ps.end(),n.get_ui());
  if(depth>60||!budget||mpz_probab_prime_p(n.get_mpz_t(),20)==0)return false;
  G Fprod=1;vector<G> fs;partial(n-1,fs,depth+1,cbrtg(n));
  for(auto&p:fs)Fprod*=p;
  if((n-1)%Fprod!=0||Fprod*Fprod*Fprod<=n)return false;
  sort(fs.begin(),fs.end());fs.erase(unique(fs.begin(),fs.end()),fs.end());
  for(auto&p:fs){bool ok=false;for(unsigned a=2;a<=128&&a<n;a++){
   if(powm(G(a),n-1,n)==1&&gcdg(powm(G(a),(n-1)/p,n)-1,n)==1){ok=true;break;}}
   if(!ok)return false;}
  // Every prime divisor is 1 mod Fprod. With Fprod^3>n, a composite n
  // has exactly two prime factors counting multiplicity. For n=(1+uF)(1+vF),
  // u*v<F and u+v<F, so divmod((n-1)/F,F) recovers u*v and u+v exactly.
  if(Fprod*Fprod>n)return true;
  G R=(n-1)/Fprod,t=R/Fprod,s=R%Fprod;
  if(t==0||s<2)return true;
  G delta=s*s-4*t;if(delta<0||!mpz_perfect_square_p(delta.get_mpz_t()))return true;
  G h=sqrtg(delta);if(mpz_odd_p(G(s-h).get_mpz_t()))return true;
  G u=(s-h)/2,v=(s+h)/2;if(u<=0||v<=0||u*v!=t)return true;
  // The explicit factors really multiply to n. A probable-prime prefilter
  // is never a certificate and cannot override this composite case.
  if((1+u*Fprod)*(1+v*Fprod)!=n)throw runtime_error("cube certificate identity");
  return false;
 }
 void partial(G n,vector<G>&fs,int depth=0,G target=0){
  auto enough=[&](){if(target==0)return false;G prod=1;for(auto&p:fs)prod*=p;return prod>target;};
  if(n==1||depth>60||enough())return;
  for(unsigned p:ps){if(p>1000)break;if(G(p)*p>n)break;while(mpz_divisible_ui_p(n.get_mpz_t(),p)){fs.push_back(G(p));n/=p;}}
  if(n==1||enough())return;
  if(n<=1000000){for(unsigned p:ps){if(G(p)*p>n)break;while(mpz_divisible_ui_p(n.get_mpz_t(),p)){fs.push_back(G(p));n/=p;}}if(n>1)fs.push_back(n);return;}
  if(!budget)return;
  if(mpz_probab_prime_p(n.get_mpz_t(),20)>0){if(cert(n,depth+1))fs.push_back(n);return;}
  G g=rho(n);if(g<=1)g=ecm(n);if(g>1&&g<n&&n%g==0){G h=n/g;
   if(g>h)swap(g,h);if(target!=0){partial(h,fs,depth+1,target);partial(g,fs,depth+1,target);}
   else{partial(g,fs,depth+1);partial(h,fs,depth+1);}
  }
 }
};
struct Result{int status=0;L tests=0;string pair;string reason;};
// Each w=u*v where u divides certified S and v divides arbitrary N.
// Both w and H/w are congruent to r mod d. Use the shorter progression.
Result test(const T&t,L budget,L cap){
 G A=t.A,B=t.B,a=t.a,q=t.q,b=B*(2*q-1),d=a*q-2*B,e=(b+1)/2;
 if(d<=0||mpz_even_p(d.get_mpz_t())||gcdg(b,d)!=1)throw runtime_error("premises");
 G H4=b*b-d*e;if(H4<=0)return {1,0,"","empty"};if(H4%4!=0)throw runtime_error("H parity");
 G H=H4/4,x0=b/d+1;if(x0<q+2)x0=q+2;if(mpz_even_p(x0.get_mpz_t()))++x0;
 G wl=(d*x0-b)/2,wh=sqrtg(H-1),r=mod(-b*inv(2,d),d);
 if(wl>wh)return {1,0,"","empty"};
 F f{t.q^t.B^0x9e3779b97f4a7c15ULL^SEED_SALT,budget};vector<G> fs;f.partial(H,fs);
 G S=1;for(auto&p:fs)S*=p;if(H%S!=0)throw runtime_error("partial product");G N=H/S;
 sort(fs.begin(),fs.end());vector<pair<G,int>> fac;for(auto&p:fs){if(fac.empty()||fac.back().first!=p)fac.emplace_back(p,1);else fac.back().second++;}
 Result out;bool incomplete=false;
 auto scan=[&](const G&u){
  G u2=S/u,l=ceildiv(wl,u),h=wh/u;if(l<1)l=1;if(h>N)h=N;if(l>h)return;
  G rr=mod(r*inv(u,d),d),first=l+mod(rr-l,d),n1=first>h?G(0):(h-first)/d+1;
  G l2=ceildiv(N,h),h2=N/l,rr2=mod(r*inv(u2,d),d),first2=l2+mod(rr2-l2,d),n2=first2>h2?G(0):(h2-first2)/d+1;
  bool reverse=n2<n1;G count=reverse?n2:n1;
  if(count>cap-out.tests){incomplete=true;return;}L c=count.get_ui();out.tests+=c;
  G z=reverse?first2:first;for(L i=0;i<c;i++,z+=d)if(N%z==0){G v=reverse?N/z:z,w=u*v;if(w<wl||w>wh||H%w!=0)throw runtime_error("w");G vv=H/w;
   if((b+2*w)%d!=0||(b+2*vv)%d!=0)throw runtime_error("congruence");
   G x=(b+2*w)/d,y=(b+2*vv)/d;
   if(x>=x0&&y>x&&mpz_odd_p(x.get_mpz_t())&&mpz_odd_p(y.get_mpz_t())){
    if(B*(2*q-1)*(2*x-1)*(2*y-1)+1!=122*A*q*x*y)throw runtime_error("bad pair");
    if(!out.pair.empty())out.pair+=" ; ";out.pair+=x.get_str()+" "+y.get_str();
   }}
 };
 auto rec=[&](auto&&self,size_t j,G u)->void{
  if(incomplete)return;if(j==fac.size()){scan(u);return;}
  auto [p,k]=fac[j];for(int i=0;i<=k;i++){self(self,j+1,u);u*=p;}
 };
 rec(rec,0,1);out.status=incomplete?0:(out.pair.empty()?1:2);out.reason=N==1?"full":"partial";if(incomplete)out.reason+=":"+N.get_str();return out;
}
int main(int argc,char**argv){
 if(argc!=8){cerr<<"budget cap B1 B2 curves rho_steps seed_salt\n";return 1;}L budget=stoull(argv[1]),cap=stoull(argv[2]);ECM_B1=stoull(argv[3]);ECM_B2=stoull(argv[4]);ECM_CURVES=stoull(argv[5]);RHO_STEPS=stoull(argv[6]);SEED_SALT=stoull(argv[7]);if(ECM_B1>ECM_B2||ECM_B2>1000000||ECM_B1<210)throw runtime_error("ECM bounds");init();vector<T> ts;T t;
 while(cin>>t.p[0]>>t.p[1]>>t.p[2]>>t.p[3]>>t.A>>t.B>>t.a>>t.q)ts.push_back(t);
 vector<Result> out(ts.size());atomic<int> done=0;atomic<int> good=0;
 #pragma omp parallel for schedule(dynamic,1)
 for(size_t i=0;i<ts.size();i++){try{out[i]=test(ts[i],budget,cap);}catch(exception&e){out[i].status=-1;out[i].reason=e.what();}
  if(out[i].status==1)++good;int n=++done;if(n%250==0){
#pragma omp critical
  {cerr<<n<<" "<<good<<endl;}}}
 for(size_t i=0;i<ts.size();i++){auto&t=ts[i];auto&x=out[i];cout<<t.p[0]<<" "<<t.p[1]<<" "<<t.p[2]<<" "<<t.p[3]<<" "<<t.q<<" "<<x.status<<" "<<x.tests<<" "<<x.reason<<" "<<x.pair<<"\n";}
}
