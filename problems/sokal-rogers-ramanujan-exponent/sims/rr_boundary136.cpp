// Boundary-only certificate via rational analytic predictors and winding.
// Local collision checker is the exact dependency; unused old main removed
// from this translation unit by its existing Local::run entry point.
#define main old_local_main
#include "rr_local_boundary_dep.cpp"
#undef main
// The nested include undefines main, so this file is built with a small
// wrapper generated from the source dependency (see proposal driver).
namespace Boundary136 {
using namespace Local;
C recip(C z){I den=norm2(z);if(den.l<=0)throw Wide{};return C(z.x/den,-z.y/den);}
Jet invComplex(const Jet&a){C ia=recip(a.a[0]);Jet b=a;b.a[0]=C();b=-Jet(ia)*b;N bn=b.norm();if(bn>=S)throw Wide{};Jet one(I::rat(1)),p=one,r=one;for(int i=1;i<=K;i++){p=p*b;r=r+p;}N tail=S;for(int i=0;i<=K;i++)tail=mulup(tail,bn);r.rem=addu(r.rem,ce(Z(tail)*S,S-bn));return Jet(ia)*r;}
struct Rational{N d=0,Q=0;vector<C> poles;vector<array<C,3>> coeff;};
C readC(){N x,y;if(!(cin>>x>>y))throw Wide{};return C(exact(x),exact(y));}
Rational readR(){Rational r;int n;cin>>n>>r.d>>r.Q;if(!cin||n<1||n>40||r.d<=0||r.Q<=0)throw Wide{};for(int j=0;j<n;j++)r.poles.push_back(readC());for(int j=0;j<=n;j++){array<C,3>a;for(auto&c:a)c=readC();r.coeff.push_back(a);}return r;}
Jet predictor(const Rational&r,const Pair&p,Jet s,Jet q){Jet y=(I::rat(1)/exact(r.Q))*(q-Jet(p.q0)),yy=y*y;auto c=[&](int j){return Jet(r.coeff[j][0])+Jet(r.coeff[j][1])*y+Jet(r.coeff[j][2])*yy;};Jet u=c(0);for(size_t j=0;j<r.poles.size();j++)u=u+c(j+1)*invComplex(s-Jet(r.poles[j]));return u;}
C box(const Jet&a){N rad=a.rem;for(int i=1;i<M;i++)rad=addu(rad,l1(a.a[i]));return expand(a.a[0],rad);}
struct Models{Jet z,u;array<Jet,5> F;};
Models model(I q,C sb,const Pair&p,const Rational&r){I q0=mid(q);C s0=mid(sb);N sd=upnorm(sb-s0),qd=mag(q-q0);Jet s(s0),qq(q0);s.a[ix(1,0)]=C(exact(sd));qq.a[ix(0,1)]=C(exact(qd));Jet z=Jet(p.a)+p.aq*(qq-Jet(p.q0))-s*s,u=predictor(r,p,s,qq),tz=z*(Jet(I::rat(1))+qq),zp(I::rat(1));auto&aq=qf2(q0,qd);array<Jet,5>T{},F{};T[0]=u*u;T[1]=I::rat(2)*u;T[2]=Jet(I::rat(1));F=T;F[0]=F[0]+z-u;F[1]=F[1]-Jet(I::rat(1));for(int j=2;j<J;j++){zp=zp*tz;Jet a=aq[j]*zp;for(int k=min(j+1,4);k>=1;k--){T[k]=a*(u*T[k]+T[k-1]);F[k]=F[k]+T[k];}T[0]=a*u*T[0];F[0]=F[0]+T[0];}return {z,u,F};}
C sqrtLower(C w){I n=isqrt(norm2(w));I x=(n+w.x)*I::rat(1,2),y=(n-w.x)*I::rat(1,2);x.l=max<N>(x.l,0);y.l=max<N>(y.l,0);I a=isqrt(x),b=isqrt(y);I im=-w.y;im.l=max<N>(0,im.l);if(a.l>0){I t=im/(I::rat(2)*a);b=I(max(b.l,t.l),min(b.h,t.h));}if(b.l>0){I t=im/(I::rat(2)*b);a=I(max(a.l,t.l),min(a.h,t.h));}return C(a,-b);}
// Five ordered boundary pieces: left real, two upper quarter circles,
// right real, then upper inner circle (mapped to a lower-right s quarter).
C sbox(I q,const Pair&p,int piece,I v){I h=exact(p.h/2),ac=p.ac(q),k=isqrt(h);if(piece==0){I e=isqrt(ac+R);return C(k+v*(e-k));}if(piece==1||piece==2){C z=arc(exact(S)-v,2-piece,R);return sqrtLower(C(ac)-z);}if(piece==3){I e=isqrt(R-ac);return C(I(),-e+v*(e-k));}return arc(v,3,k);}
bool polefree(I q,const Pair&p,const Rational&r){for(C s:r.poles){if(s.x.h<0||s.y.l>0)continue;C z=C(p.ac(q))-s*s;if(lonorm(z)>R.h)continue;if(norm2(s).h< p.h/2)continue;return false;}return true;}
uint64_t nodes=0,leaves=0;vector<C> centers;
N normmax=0,lipr=numeric_limits<N>::max(),lipi=numeric_limits<N>::max(),massr=numeric_limits<N>::max(),massi=numeric_limits<N>::max(),massnorm=0,minder=numeric_limits<N>::max();
array<uint64_t,8> fails{};
bool cell(I q,const Pair&p,const Rational&r,int piece,I v){try{C sb=sbox(q,p,piece,v);auto o=model(q,sb,p,r);C pred=box(o.u),outer=expand(pred,3*r.d);if(upnorm(outer)>Umax.l){fails[0]++;return false;}C aa=mid(o.F[1].a[0]);N dev=addu((o.F[1]-Jet(aa)).norm(),eps.h),am=lonorm(aa);if(dev>=am){fails[1]++;return false;}N m=am-dev;N res=addu(o.F[0].norm(),eps.h),eta=3*r.d,pow=eta,diff=2*eps.h;for(int j=2;j<=4;j++){diff=addu(diff,checked(Z(j)*mulup(o.F[j].norm(),pow)));pow=mulup(pow,eta);}diff=addu(diff,checked(5*Z(mulup(major5(q,box(o.z),outer),pow))));if(diff>=m){fails[2]++;return false;}if(Z(res)*S>=Z(r.d)*(m-diff)){fails[3]++;return false;}
 bool lip=piece==3;I x=box(o.z).x;bool mass=lip&&x.h>=masslo.l&&x.l<=masshi.h;if(lip&&(pred.x.l<=S+r.d||pred.y.l<=lipmin.h+r.d)){fails[4]++;return false;}if(mass&&pred.y.l<=massim.h+r.d){fails[5]++;return false;}
 N n=addu(upnorm(pred),r.d);normmax=max(normmax,n);minder=min(minder,m);if(lip){lipr=min(lipr,pred.x.l-r.d);lipi=min(lipi,pred.y.l-r.d);}if(mass){massr=min(massr,pred.x.l-r.d);massi=min(massi,pred.y.l-r.d);massnorm=max(massnorm,n);}centers.push_back(aa);leaves++;return true;
 }catch(Wide&){fails[6]++;return false;}}
bool coverBoundary(I q,const Pair&p,const Rational&r,int piece,N lo,N hi,int depth){nodes++;if(cell(q,p,r,piece,I(lo,hi)))return true;if(depth>=20||hi-lo<2){cerr<<"BOUNDARY FAIL piece="<<piece<<" v="<<double(lo)/S<<" q="<<val(q)<<" depth="<<depth<<" fails";for(auto a:fails)cerr<<" "<<a;cerr<<endl;return false;}N m=lo+(hi-lo)/2;return coverBoundary(q,p,r,piece,lo,m,depth+1)&&coverBoundary(q,p,r,piece,m,hi,depth+1);}
int winding(){int n=0;assert(centers.size()>2);for(size_t i=0;i<centers.size();i++){C a=centers[i],b=centers[(i+1)%centers.size()];N x=a.x.l,y=a.y.l,u=b.x.l,v=b.y.l;Z cross=Z(x)*v-Z(y)*u;if(y<=0&&v>0&&cross>0)n++;if(v<=0&&y>0&&cross<0)n--;}return n;}
C at(I q,C s,const Pair&p,const Rational&r){I q0=mid(q);C s0=mid(s);Jet ss(s0),qq(q0);ss.a[ix(1,0)]=C(exact(upnorm(s-s0)));qq.a[ix(0,1)]=C(exact(mag(q-q0)));return box(predictor(r,p,ss,qq));}
bool check(I q,const Pair&p,const Rational&r){if(r.Q<mag(q-p.q0)||!polefree(q,p,r)){cerr<<"pole or Q fail"<<endl;return false;}for(int k=0;k<5;k++)if(!coverBoundary(q,p,r,k,0,S,0))return false;if(winding()!=0){cerr<<"winding fail "<<winding()<<endl;return false;}I q0=mid(q),h=exact(p.h/2);C left=at(q0,C(isqrt(h)),p,r),z0=at(q0,C(isqrt(p.ac(q0))),p,r);if(Z(upnorm(left-C(p.bc(q0)-p.k)))+r.d>=p.delta||Z(upnorm(z0))+r.d>=S/2){cerr<<"anchor fail"<<endl;return false;}
 if(criticalHi>=masslo.l||normmax>Umax.l||lipr<=S||lipi<=lipmin.h||massi<=massim.h||massr<=S||massnorm>Umax.l)return false;
 cout<<"BOUNDARY PASS q="<<q.l<<","<<q.h<<" pair="<<p.h<<" poles="<<r.poles.size()<<" d="<<r.d<<" nodes="<<nodes<<" leaves="<<leaves<<" winding=0 critical="<<criticalHi<<" norm="<<normmax<<" lip="<<lipr<<","<<lipi<<" mass="<<massr<<","<<massi<<","<<massnorm<<" derivative="<<minder<<endl;return true;}
int run(int argc,char**argv){assert(argc==7);string mode=argv[1];int group=stoi(argv[2]);configure(group);lipmin=I::rat(1,1000);I q(stoll(argv[3]),stoll(argv[4]));double zg=stod(argv[5]),ug=stod(argv[6]);Pair p;if(!paircert(q,p,zg,ug)){cerr<<"pair fail"<<endl;return 1;}cout<<"PAIR "<<p.q0.l<<" "<<p.a.l<<" "<<p.b.l<<" "<<p.aq.l<<" "<<p.bq.l<<" "<<p.h<<" "<<p.delta<<" "<<p.k.l<<" "<<p.k.h<<endl;if(mode=="propose")return 0;assert(mode=="check");try{return check(q,p,readR())?0:1;}catch(Wide&){cerr<<"wide failure"<<endl;return 1;}}
}
int main(int argc,char**argv){return Boundary136::run(argc,argv);}
