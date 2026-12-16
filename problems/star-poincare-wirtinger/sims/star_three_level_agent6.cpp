// Rigorous source-independent exclusion of a third leaf level at n<=18.
// Compile: g++ -O2 -std=c++17 -fno-fast-math -ffp-contract=off star_three_level_agent6.cpp -lmpfr -lgmp -o star3
// Requires IEEE-754 binary64, round-to-nearest basic operations, and MPFR.
#include <mpfr.h>
#include <algorithm>
#include <array>
#include <cassert>
#include <cfenv>
#include <chrono>
#include <cmath>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <limits>
#include <map>
#include <utility>
#include <vector>
using namespace std;
static constexpr double INF=numeric_limits<double>::infinity();
static double down(double x){assert(isfinite(x)); return nextafter(x,-INF);}
static double up(double x){assert(isfinite(x)); return nextafter(x,INF);}
struct I {
    double l,h;
    I(double a=0):l(a),h(a){assert(isfinite(a));}
    I(double a,double b):l(a),h(b){assert(isfinite(a)&&isfinite(b)&&a<=b);}
    double absmax()const{return max(abs(l),abs(h));}
};
static I operator+(I a,I b){return I(down(a.l+b.l),up(a.h+b.h));}
static I operator-(I a){return I(-a.h,-a.l);}
static I operator-(I a,I b){return a+-b;}
static I operator*(I a,I b){
    const double v[4]={a.l*b.l,a.l*b.h,a.h*b.l,a.h*b.h};
    double l=down(*min_element(v,v+4)),h=up(*max_element(v,v+4));
    if((a.l>=0&&b.l>=0)||(a.h<=0&&b.h<=0))l=max(0.,l);
    if((a.l>=0&&b.h<=0)||(a.h<=0&&b.l>=0))h=min(0.,h);
    return I(l,h);
}
static I operator/(I a,I b){assert(b.l>0||b.h<0);return a*I(down(1/b.h),up(1/b.l));}
static I nonneg(I a){assert(a.h>=0);return I(max(0.,a.l),a.h);}
static bool intersect(I &a,I b){double l=max(a.l,b.l),h=min(a.h,b.h);if(l>h)return false;a=I(l,h);return true;}
static double mid(I a){return a.l+(a.h-a.l)/2;}
static double rad(I a,double m){return max(up(m-a.l),up(a.h-m));}
struct MP {
    mpfr_t a,b,c;
    MP(){mpfr_init2(a,53);mpfr_init2(b,53);mpfr_init2(c,53);}
    ~MP(){mpfr_clear(a);mpfr_clear(b);mpfr_clear(c);}
    double pow(double x,double y,mpfr_rnd_t r){
        assert(x>=0&&y>0);if(x==0)return 0;if(x==1)return 1;
        mpfr_set_d(a,x,MPFR_RNDN);mpfr_set_d(b,y,MPFR_RNDN);mpfr_pow(c,a,b,r);
        double z=mpfr_get_d(c,r);assert(isfinite(z)&&z>=0);return z;
    }
    double log(double x,mpfr_rnd_t r){assert(x>0);if(x==1)return 0;mpfr_set_d(a,x,MPFR_RNDN);mpfr_log(c,a,r);double z=mpfr_get_d(c,r);assert(isfinite(z));return z;}
};
static MP mp;
static I power(I t,I p){t=nonneg(t);assert(p.l>0);return I(mp.pow(t.l,t.l<1?p.h:p.l,MPFR_RNDD),mp.pow(t.h,t.h<1?p.l:p.h,MPFR_RNDU));}
static I plog(I t,I p,I tp){
    t=nonneg(t);
    if(t.h==0)return 0;
    if(t.l==0){double h=t.h<=1?0:(I(mp.pow(t.h,p.h,MPFR_RNDU))*I(mp.log(t.h,MPFR_RNDU))).h;return I(down(-1/p.l),h);}
    return tp*I(mp.log(t.l,MPFR_RNDD),mp.log(t.h,MPFR_RNDU));
}
struct Ratio { I R,Rp,Rz,Rs; };
static Ratio two(int u,int v,I p,I x,bool deriv){
    I a=(v+x)/u,b=a+x,c=nonneg(1-x),q=p-1;
    I ap=power(a,p),bp=power(b,p),xp=power(x,p),cp=power(c,p);
    I N=u*ap+v+xp,D=u*bp+v*cp,R=N/D;
    if(!deriv)return {R,0,0,0};
    I Np=u*plog(a,p,ap)+plog(x,p,xp),Dp=u*plog(b,p,bp)+v*plog(c,p,cp);
    return {R,(Np-R*Dp)/D,0,0};
}
struct Winner{double x;I R,Rp,R0;};
static map<pair<double,double>,Winner> winners;
static Winner winner(int n,I p){
    auto key=make_pair(p.l,p.h);auto it=winners.find(key);if(it!=winners.end())return it->second;
    int u=n-2,v=1;double pm=mid(p),l=0,h=1;
    auto f=[&](double x){double a=(v+x)/u,b=a+x;return (u*pow(a,pm)+v+pow(x,pm))/(u*pow(b,pm)+v*pow(1-x,pm));};
    for(int i=0;i<50;i++){double a=(2*l+h)/3,b=(l+2*h)/3;if(f(a)>f(b))h=b;else l=a;}
    double x=(l+h)/2;assert(x>0&&x<1);
    auto r=two(u,v,p,x,true);auto r0=two(u,v,pm,x,false);
    Winner w={x,r.R,r.Rp,r0.R};winners.emplace(key,w);return w;
}
struct Three{ I r,w,a,b,c,d,ap,bp,cp,dp,rp,wp,N,D,R; };
static Three data(int u,int v,I p,I z,I s){
    int n=u+v+1;
    I r=nonneg(u*z/(v-1+s)),w=nonneg(u*nonneg(1-z)/n),a=nonneg(1-w),b=r+w,d=nonneg(s*r),c=d+w;
    I ap=power(a,p),bp=power(b,p),cp=power(c,p),dp=power(d,p),rp=power(r,p),wp=power(w,p);
    I N=u*ap+(v-1)*bp+cp+wp,D=u+(v-1)*rp+dp;
    return {r,w,a,b,c,d,ap,bp,cp,dp,rp,wp,N,D,N/D};
}
// All necessary conditions for a distinct third level; no assumption of source theorem.
static bool possible(int u,int v,I p,const Three&t,I lower,I &aq,I&bq,I&cq,I&dq,I&rq,I&wq){
    I lam=t.R;if(!intersect(lam,I(lower.l,max(lower.l,lam.h)))||lam.h<lower.l)return false;
    if(t.r.h<=1||t.w.h<=0)return false;
    I q=p-1;aq=power(t.a,q);bq=power(t.b,q);cq=power(t.c,q);dq=power(t.d,q);rq=power(t.r,q);wq=power(t.w,q);
    I mom=(v-1)*rq+dq;if(mom.l>=u+1||mom.h<=u)return false;
    if(!intersect(lam,(bq+aq)/(1+rq))||!intersect(lam,(cq+aq)/(1+dq)))return false;
    I momden=u+1-mom;if(momden.h<=0)return false;
    if(momden.l>0&&!intersect(lam,(aq+wq)/momden))return false;
    // Stationarity at positive leaf and mean multiplier.
    I E0=(v+1)*aq-(u+v+1)*lam+wq+(v-1)*bq+cq;
    if(E0.l>0||E0.h<0)return false;
    // Hessian on the fixed-mean hyperplane: one positive slope and two negative slopes.
    I A=lam*power(t.r,p-2)-power(t.b,p-2);
    I B=power(t.c,p-2)-lam*power(t.d,p-2);
    I C=lam-power(t.a,p-2);
    if(A.h<=0||B.h<=0||C.h<=0)return false;
    A=nonneg(A);B=nonneg(B);C=nonneg(C);
    I H=B*((v-1)*C+u*A)-A*C;
    if(H.l>0)return false;
    return true;
}
static Ratio deriv(int u,int v,I p,I z,I s,const Three&t,I aq,I bq,I cq,I dq,I rq,I wq){
    I rz=u/(v-1+s),rs=-t.r/(v-1+s),wz=-I(u)/(u+v+1),dz=s*rz,ds=t.r+s*rs;
    I Nz=p*(-u*aq*wz+(v-1)*bq*(rz+wz)+cq*(dz+wz)+wq*wz),Dz=p*((v-1)*rq*rz+dq*dz);
    I Ns=p*((v-1)*bq*rs+cq*ds),Ds=p*((v-1)*rq*rs+dq*ds);
    I Np=u*plog(t.a,p,t.ap)+(v-1)*plog(t.b,p,t.bp)+plog(t.c,p,t.cp)+plog(t.w,p,t.wp);
    I Dp=(v-1)*plog(t.r,p,t.rp)+plog(t.d,p,t.dp);
    return {t.R,(Np-t.R*Dp)/t.D,(Nz-t.R*Dz)/t.D,(Ns-t.R*Ds)/t.D};
}
struct Box { I p,z,s; int depth; };
struct Stats { uint64_t nodes=0,prune=0,compare=0; int depth=0; double margin=INF; };
static Stats exclude(int n,int v,double lo,double hi){
    int u=n-1-v;assert(v>=2&&v<=u);winners.clear();
    // r>1 implies z>(v-1)/u. Use an outward lower endpoint.
    vector<Box> stack={{I(lo,hi),I(max(0.,down(double(v-1)/u)),1),I(0,1),0}};
    Stats st;
    while(!stack.empty()){
        auto B=stack.back();stack.pop_back();st.nodes++;st.depth=max(st.depth,B.depth);
        if(st.nodes>50000000||B.depth>90){fprintf(stderr,"CAP n=%d v=%d p=[%.17g,%.17g] z=[%.17g,%.17g] s=[%.17g,%.17g] nodes=%llu depth=%d\n",n,v,B.p.l,B.p.h,B.z.l,B.z.h,B.s.l,B.s.h,(unsigned long long)st.nodes,B.depth);abort();}
        I p=B.p,z=B.z,s=B.s;
        // r>1 and moment bound can be applied before computing all p powers.
        I r=nonneg(u*z/(v-1+s));
        I mom=(v-1)*power(r,p-1)+power(nonneg(s*r),p-1);
        if(r.h<=1||mom.l>=u+1||mom.h<=u){st.prune++;continue;}
        Three t=data(u,v,p,z,s);auto w=winner(n,p);
        double direct=down(w.R.l-t.R.h);
        if(direct>0){st.compare++;st.margin=min(st.margin,direct);continue;}
        I aq,bq,cq,dq,rq,wq;
        if(!possible(u,v,p,t,w.R,aq,bq,cq,dq,rq,wq)){st.prune++;continue;}
        auto rr=deriv(u,v,p,z,s,t,aq,bq,cq,dq,rq,wq);
        double pm=mid(p),zm=mid(z),sm=mid(s);
        auto c=data(u,v,pm,zm,sm);double center=down(w.R0.l-c.R.h);
        double bp=up((w.Rp-rr.Rp).absmax()*rad(p,pm)),bz=up(rr.Rz.absmax()*rad(z,zm)),bs=up(rr.Rs.absmax()*rad(s,sm));
        double margin=down(down(down(center-bp)-bz)-bs);
        if(margin>0){st.compare++;st.margin=min(st.margin,margin);continue;}
        // Bisection selected only by interval-width heuristic; both closed children kept.
        if(bp>=max(bz,bs)&&p.l<pm&&pm<p.h){stack.push_back({I(pm,p.h),z,s,B.depth+1});stack.push_back({I(p.l,pm),z,s,B.depth+1});}
        else if(bz>=bs&&z.l<zm&&zm<z.h){stack.push_back({p,I(zm,z.h),s,B.depth+1});stack.push_back({p,I(z.l,zm),s,B.depth+1});}
        else{assert(s.l<sm&&sm<s.h);stack.push_back({p,z,I(sm,s.h),B.depth+1});stack.push_back({p,z,I(s.l,sm),B.depth+1});}
    }
    assert(st.nodes==2*(st.prune+st.compare)-1);return st;
}
int main(int argc,char**argv){
    assert(numeric_limits<double>::is_iec559&&numeric_limits<double>::digits==53&&fegetround()==FE_TONEAREST);
    printf("MPFR %s\n",mpfr_get_version());fflush(stdout);
    auto start=chrono::steady_clock::now();
    if(argc==5){int n=atoi(argv[1]),v=atoi(argv[2]);double lo=atof(argv[3]),hi=atof(argv[4]);auto s=exclude(n,v,lo,hi);printf("PASS %d %d %.17g %.17g nodes=%llu depth=%d prune=%llu compare=%llu margin=%.17g\n",n,v,lo,hi,(unsigned long long)s.nodes,s.depth,(unsigned long long)s.prune,(unsigned long long)s.compare,s.margin);}
    else{
        const array<pair<int,int>,5> bands={{{3,4},{4,6},{6,10},{10,15},{15,20}}};
        for(auto [lo,hi]:bands){Stats total;int count=0;
            for(int n=4;n<=18;n++){
                for(int v=2;v<=(n-1)/2;v++){auto s=exclude(n,v,lo,hi);count++;total.nodes+=s.nodes;total.prune+=s.prune;total.compare+=s.compare;total.depth=max(total.depth,s.depth);total.margin=min(total.margin,s.margin);}
                printf("n=%d band=%d..%d cumulative=%llu\n",n,lo,hi,(unsigned long long)total.nodes);fflush(stdout);
            }
            printf("PASS band=%d..%d cases=%d nodes=%llu depth=%d prune=%llu compare=%llu margin=%.17g\n",lo,hi,count,(unsigned long long)total.nodes,total.depth,(unsigned long long)total.prune,(unsigned long long)total.compare,total.margin);fflush(stdout);
        }
    }
    printf("elapsed %.3f seconds\n",chrono::duration<double>(chrono::steady_clock::now()-start).count());
}
