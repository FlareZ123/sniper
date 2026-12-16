// Exact alternating word-ball capacities and integer boundary averaging.
#include "multilevel112_lib.cpp"

// For t<=n-2 the Vosper profile is safe. For t=n-1 use Kneser only.
// A nontrivial proper period H has C>=3 occupied cosets, since C=2
// and symmetric generating image would imply A+H=G.
I profile(I j,I s,I D2,I gap,bool vosper){
    if(!j)return 0;
    I b=max(2*s*j,min(j*gap+1,(j/2)*D2+(j%2)*2*s));
    if(j==2)b=max(b,D2);
    if(vosper)b=max(b,j*(2*s+2)-3);
    return b;
}
struct WordProfile{
    vector<I> B,S;
    WordProfile(I s,I D2,I gap,bool vosper,I tmax){
        B.push_back(0);S.push_back(0);
        for(I j=1;B.back()<tmax;++j){I b=max(B.back(),profile(j,s,D2,gap,vosper));S.push_back(S.back()+j*(b-B.back()));B.push_back(b);}
    }
    I cost(I t)const{if(!t)return 0;auto it=lower_bound(B.begin(),B.end(),t);assert(it!=B.end());I j=it-B.begin();return S[j-1]+j*(t-B[j-1]);}
    I gain(I beta,I tmax)const{
        I z=0;I t=min(2*beta-1,tmax);I j=lower_bound(B.begin(),B.end(),t)-B.begin();
        // evaluate endpoints and exact 2beta-1 (or 2beta-2), plus nearby levels.
        auto eval=[&](I x){if(x>0&&x<=tmax&&x>=beta-1)z=max(z,cd(beta*(x-beta+1),cost(x)));};
        eval(t);
        for(I k=max<I>(1,j-3);k<=min<I>(B.size()-1,j+2);++k)eval(B[k]);
        return z;
    }
};
I gap125(I s);
I exact_inc(I s,I n0,I Mh,I D2,I beta0){
    I gap=gap125(s);I g=highg2(s,n0,D2);I betaHi=Mh/2;
    I old=increment(s,n0,g,beta0),best=INT64_MAX;
    if(beta0>betaHi)return s+100000; // impossible beta
    bool v=n0>=2*(2*s+1);
    WordProfile p(s,D2,gap,false,2*betaHi),q(s,D2,gap,v,2*betaHi);
    for(I beta=beta0;beta<=betaHi;++beta){
        I smooth=increment(s,n0,g,beta);
        if(smooth>=best)break; // both old smooth ratios monotone (A112)
        // t<=2beta-1 always <= actual n-1. t<=2beta-2 always <=n-2.
        I a=max(smooth,p.gain(beta,2*beta-1));
        if(v)a=max(a,q.gain(beta,2*beta-2));
        best=min(best,a);
        if(best<=old)break;
    }
    return best;
}
// Exact capacity of a symmetric subset of the signed envelope, containing 0,
// occupying C=1+eps+2*k cosets of a nontrivial H of order h.
I symmetric_cap(I h,I eps,I k){
 I C=1+eps+2*k,A=inv(h-1);
 if(h%2==0)return min(C*h/2+1,2*A+1+eps*(h/2+1)+k*h);
 I ans=0;
 for(I a=0;a<=A;++a){I r=min(capbin[h],h-F(a)),L=h/2;
 I p=k==0?0:k==1?r:k*min(L,r)+(r>L);
 ans=max(ans,(eps?h:2*a+1)+2*p);}
 return ans;
}
vector<I> yloss125,subgap125;
void initloss125(I m){
 I amax=m+2;vector<I> exp(amax+1,INT64_MAX),gap(amax+1,INT64_MAX);
 for(I h=2;h<=2*amax;++h){
  for(I eps:{0,1})for(I k=0;(eps+2*k)*h<=3*amax;++k){
    I C=1+eps+2*k,cap=min(amax,symmetric_cap(h,eps,k));
    if(cap>=1){exp[cap]=min(exp[cap],C*h);if(k>=1)gap[cap]=min(gap[cap],(C-1)*h);}
  }
 }
 for(I a=amax-1;a>=0;--a){exp[a]=min(exp[a],exp[a+1]);gap[a]=min(gap[a],gap[a+1]);}
 yloss125.assign(amax+1,1);subgap125.assign(amax+1,0);
 for(I a=1;a<=amax;++a){yloss125[a]=max<I>(1,2*a-exp[a]);subgap125[a]=min(3*a,gap[a]);}
}
I gap125(I s){return max(subgap(s),subgap125[2*s+1]);}
// All t levels retained; shrink symmetric fibres to total a0 if necessary.
// A direct exact minimum at t=3, and weighted path average at other t.
I paths125(I a0,I t,I X){
 I best=INT64_MAX;
 for(I y=1;y<=a0-t+1;y+=2){
  I Y=yloss125[y],XY=(X+Y)/2;
  if(t==3){I x=(a0-y)/2;
   I z=2*(2*x-X)+2*(x+y-XY)+max(2*x-X,2*y-Y);best=min(best,z);continue;}
  I dloss=Y+2*XY+(2*t-4)*X,floss=2*XY+(2*t-3)*X;
  // Minimize maximum of diagonal, frame and central-row paths over endpoints.
  I sloss=Y+(t-1)*XY+(t-1)*X;
  for(I x=1;2*x<=a0-y-(t-3);++x){
   I z=max({4*a0-2*x-dloss,2*a0+2*(t-1)*x-floss,2*a0+(t-1)*(x+y)-sloss});
   best=min(best,z);
  }
 }
 return best;
}
// Cache the path minimum by a0,t and X (the usual X is 1).
vector<vector<I>> pathcache;
I pathlb(I a0,I t,I X){if(X!=1)return paths125(a0,t,X);I &x=pathcache[a0][t];if(x<0)x=paths125(a0,t,X);return x;}
bool levelgate125(I x,I a0){if(x<=a0)return true;I L=5;while(L*x>=3*(L-1)*a0&&L<=a0)L+=2;if(L>a0)return false;I X=lx(x);
 for(I t=3;t<L;t+=2)if(x>=pathlb(a0,t,X))return false;
 // A' is symmetric and any finite kernel must meet at least L cosets.
 return L*(x-a0)<(L-1)*(2*a0-min(ly((x-a0)/(L-1)),yloss125[a0]));
}
I lowd125(I s,I n,I a0){I a=2*s+1;if(a0<31)return 0;I hi=min({3*a0-2,3*a-4,a0+2*((n-1)/12)+1,a+2*max((n-1+s*(s-1)/2)/s,s+dense_allow[s])+1}),lo=0;while(lo<hi){I x=(lo+hi+1)/2;if(levelgate125(x,a0))lo=x;else hi=x-1;}return lo;}
vector<I> spanmin;
// A span-changing deletion has a disjoint translate, hence exactly halves
// the support. Branch over that alternative, retaining span lower bounds
// in the span-preserving case. No artificial decrease of span is allowed.
Res desc_branch(I m,I v,I Mh,I s,I bmax,I nprev,I &rows,I &spec,I &gainrows){
 while(s>=15){++rows;I deficit=T(s)-bmax,p=max<I>(0,s-v),bmin=max(F(s),pairedmin(s,v));
 if(bmax<bmin)return {true,s,deficit};if(deficit<0)return {false,s,deficit};
 I sp=min(m-1,s+p),ml=F(m-1)+1,qmax=max<I>(1,(F(m)-1)/F(sp));ml+=ml%2;
 I n=max({F(sp)+1,bmin+T(p)+1,cd(ml,qmax),spanmin[sp],nprev}),dmin=max(T(p)+1,n-bmax);
 if(n>Mh)return {true,s,deficit};
 I beta=min(bmin,dmin),ratio=min(bmax*(Mh-1)/dmin,bmax*(bmax+dmin-1)/dmin);
 if(ratio<1)return {true,s,deficit};I bad=63-__builtin_clzll((uint64_t)ratio),a0=2*s+1-2*bad,d2=lowd125(s,n,a0),a=exact_inc(s,n,Mh,d2,beta);
 spec+=(d2>=4*s+2);gainrows+=(a>s);
 I nextb=bmax-a,dropb=min(nextb,bmax/2),nextmin=max(F(s-1),pairedmin(s-1,v));
 if(dropb>=nextmin){
   I dropspan=Mh/2,sp2=min(m-1,s-1+max<I>(0,s-1-v));
   if(dropspan>=spanmin[sp2]&&dropspan>nextmin){
      auto z=desc_branch(m,v,dropspan,s-1,dropb,0,rows,spec,gainrows);if(!z.pass)return z;
   }
 }
 bmax=nextb;nprev=n;--s;
 }
 return {bmax<max(F(s),pairedmin(s,v)),s,T(s)-bmax};
}
Res desc3(I m,I v,I Mh,I s,I &rows,I &spec,I &gainrows){return desc_branch(m,v,Mh,s,T(s),0,rows,spec,gainrows);}
// Exact singleton-count-conditioned greedy, with a triangular seed
// consisting of one representative of each of ell intact antipodal pairs.
I gainx(I z,I d){I t=2*z-1,a=max(cd(z*z,D(t,d)),cd(z*(d-z+1),d));for(I k=d;k<=t;k+=d)a=max(a,cd(z*(k-z+1),D(k,d)));return a;}
I defectx(I m,I u){I g=m+u+2,a=(m+1)/2-1;for(I delta=defect(m,u);delta>=0;--delta){bool ok=true;auto test=[&](I t){if(t>0&&t<=2*delta-2&&delta*(t-delta+1)>a*(D(t+3,g)-3))ok=false;};test(2*delta-2);for(I t=g-3;t<=2*delta-2;t+=g)test(t);if(ok)return delta;}assert(false);return 0;}
I upx(I m,I u){I v=min(2*(F(m)-1),F(m)-1+defectx(m,u));return v-v%2;}
// Exact even-lift extraction budget, retaining the parity reserve in the
// residual, hence excluding index two. Every remaining lift order divides M.
vector<I> exbudget;
I lift_budget(I m,I M){I b=m;for(I h=2;h<=M/3;h+=2){if(M%h)continue;I q=M/h;if(q<3)continue;I A=min({inv(h-1),inv((F(m)-1)/q),h/2-1});for(I a=0;a<=A;++a){I L=max(h/2,F(a));assert(L<h);I z=min(q,max<I>(0,cd(F(m)-q*L,h-L)));if(z==0)continue;I l=-1,r=m-a+1;while(r-l>1){I c=(l+r)/2;if(Z(c,h/2)>=z)r=c;else l=c;}b=min(b,m-a-r);}}return b;}
void initbudget(I m){I ml=F(m-1)+1;ml+=ml%2;I mh=2*(F(m)-1);exbudget.assign(mh/2+1,-1);for(I M=ml;M<=mh;M+=2)exbudget[M/2]=lift_budget(m,M);}
// Keep each ambient order that actually survives the exact greedy.
vector<I> residual_M(I m,I u){I ml=F(m-1)+1;ml+=ml%2;I mh=upx(m,u);if(ml>mh)return {};I nc=cap(m,mh),bmax=m-(m+1)/2-2;vector<I> z(bmax+1,1);
 for(I ell=0;ell<=min(bmax,max<I>(0,(m-u)/2-2));++ell){I a=T(ell)+1;z[ell]=max(z[ell],a);for(I i=ell;i<bmax;++i){I j=i-ell+2,dels=min(j,u+ell),d=max(m-2-i,m+u-2*dels-2*((j-dels)/2));assert(d>=30);a=max(F(i+1),a+gainx(a,d));z[i+1]=max(z[i+1],a);if(a>mh/2){for(I k=i+2;k<=bmax;++k)z[k]=max(z[k],a);break;}}}
 for(I b=1;b<=bmax;++b)z[b]=max(z[b],z[b-1]);vector<I> ret;
 for(I M=ml;M<=mh;M+=2){I b=min(bmax,max(m-need(m,M,nc),exbudget[M/2]));if(b<0||z[b]<=M/2)ret.push_back(M);}return ret;}
// All possible span orders satisfying divisibility, origin and saturation.
// A cache of the minimum n>=F(sp)+1 under these necessary conditions.
void initspan(I m,const vector<I>&Ms){spanmin.assign(m+1,INT64_MAX);for(I M:Ms){auto use=[&](I n){I q=M/n;if(n<=1)return;I sp=min({m-1,inv(n-1),inv((F(m)-1)/q)});if(sp>=0)spanmin[sp]=min(spanmin[sp],n);};for(I d=1;d*d<=M;++d)if(M%d==0){use(d);use(M/d);}}for(I sp=m-1;sp>=0;--sp)spanmin[sp]=min(spanmin[sp],spanmin[sp+1]);}
int main(int argc,char**argv){
 I lo=argc>1?atoll(argv[1]):64,hi=argc>2?atoll(argv[2]):285;assert(lo>=64&&hi<=285&&lo<=hi);
 initdense(hi/2+2);divlist.resize(2*hi+7);for(I d=1;d<(I)divlist.size();++d)for(I h=d;h<(I)divlist.size();h+=d)divlist[h].push_back(d);
 I rows=0,spec=0,gainrows=0,lastfail=0,passed=0,upass=0,ufail=0,globalM=0;
 for(I m=lo;m<=hi;++m){initcap(m);initloss125(m);pathcache.assign(m+3,vector<I>(m+3,-1));initbudget(m);gcache.assign(m/2+3,0);
 I parity=m%2,l=-1,r=(m-parity)/2+1;while(r-l>1){I t=(l+r)/2;if(exclude(m,2*t+parity))r=t;else l=t;}I umax=2*r+parity-2;bool all=true;
 I largest=0,smallest=0,failM=0;
 for(I u=(parity?1:2);u<=umax;u+=2){auto Ms=residual_M(m,u);if(Ms.empty()){++upass;continue;} I v=(u+1)/2,Mh=Ms.back();initspan(m,Ms);auto a=desc3(m,v,Mh,m/2,rows,spec,gainrows);auto b=parity?desc3(m,v,Mh,(m+1)/2,rows,spec,gainrows):a;bool ok=a.pass&&b.pass;upass+=ok;ufail+=!ok;if(!ok){all=false;if(!smallest)smallest=u;largest=u;failM=max(failM,Mh);globalM=max(globalM,Mh);}}
 passed+=all;if(!all)lastfail=m;cout<<m<<","<<umax<<","<<all<<","<<smallest<<","<<largest<<","<<lx(2*m)<<","<<ly(2*m)<<","<<failM<<endl;}
 cerr<<"m rows="<<(hi-lo+1)<<" pass="<<passed<<" lastfail="<<lastfail<<" u pass="<<upass<<" u fail="<<ufail<<" states="<<rows<<" spec="<<spec<<" gain="<<gainrows<<" max residual M="<<globalM<<"\n";assert(lastfail<=136);return 0;
}
