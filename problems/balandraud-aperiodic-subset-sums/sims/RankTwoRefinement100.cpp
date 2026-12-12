#define main rank2_main
#include "rank2_certificate100.cpp"
#undef main
#include <fstream>
I maxa3(const vector<Div>&ds){I a=0;for(auto d:ds)if(d.q>=3)a=max(a,d.a);return a;}
I step2(I z,I x,I g,I i,I amax){assert(z>=1&&x>=1&&g>=2);I d=4*z+g-2;I zpart=x>amax?z:cd(z,2);I gain=max({min(cd(zpart+1,2),cd(x+2,4)), z<=x+1?cd(z*(x-z+1),x):0, cd(8*g*z*z,d*d)});return max(z+gain,F(i+1));}
vector<I> primes(I M){vector<I> p;for(I d=3;d*d<=M;d+=2)if(M%d==0){p.push_back(d);while(M%d==0)M/=d;}if(M>1&&M%2)p.push_back(M);return p;}
struct Caps{vector<I> p,cap;vector<vector<I>> cond;};
I mult(I h,I p2,const Caps& caps){I L=h/p2;for(size_t i=0;i<caps.p.size();i++)if(h%caps.p[i]==0)L=min(L,h/caps.p[i]*caps.cap[i]);return L;}
bool virtual_loss(I m,I M,I oddh,I loss,const vector<Div>&ds,const Caps&caps){for(auto d:ds){if(d.h%oddh)continue;I h=d.h,q=d.q,p2=d.p2,L=mult(h,p2,caps);for(I a=0;a<=min(d.a,L);a++){I z=Q(max(0LL,m-a-loss),L);if(z>=q)continue;if(max(3*M/4,h*z+(q-z)*max(F(a),h-h/p2))<F(m))return false;}}return true;}
Caps getcaps(I m,I M,const vector<Div>&ds){Caps c;I odd=M/(M&-M);c.p=primes(odd);c.cap=c.p;c.cond.resize(c.p.size());
 bool changed=true;while(changed){changed=false;
  for(size_t i=0;i<c.p.size();i++){I p=c.p[i];I A=0;for(auto d:ds)if(d.h==p)A=d.a;
   I maxloss=0;for(I k=1;k<=c.cap[i]/2;k++){if(!virtual_loss(m,M,p,2*k,ds,c))break;maxloss=2*k;}
   auto& cs=c.cond[i];cs.assign(A+1,c.cap[i]);
   for(I a=0;a<=A;a++)for(I n=1;n<=c.cap[i];n++)for(I k=1;k<=min(n/2,maxloss/2);k++)if(k*(n-k)+F(a)>=p){cs[a]=min(cs[a],n-1);break;}
   if(cs[0]<c.cap[i]){c.cap[i]=cs[0];changed=true;}
  }
 }
 return c;
}
bool impossible2(I m,I M,I b,const vector<Div>& ds,const Caps&caps){for(auto d:ds){I h=d.h,q=d.q,p2=max(2LL,d.p2);if(h%p2)continue;I L=mult(h,p2,caps),amax=min({d.a,h/p2-1,L});for(I a=0;a<=amax;a++){I c=max(0LL,m-b-a),z=Q(c,L);if(z>=q)continue;I N=max(3*M/4,h*z+(q-z)*max(F(a),h-h/p2));if(N<F(m))return false;}}return true;}
struct AugDiv{Div d;bool oddFaithful;I cap,primeIndex;};
vector<AugDiv> augdivs(I m,I M,const vector<Div>&ds,const Caps&caps){vector<AugDiv> ad;for(auto d:ds){I pi=-1;for(size_t j=0;j<caps.p.size();j++)if(caps.p[j]==d.h)pi=j;ad.push_back({d,d.h%2&&d.q>8&&virtual_loss(m,M,d.h,2,ds,caps),mult(d.h,1,caps),pi});}return ad;}
I envelope_g(I M,I env,I u,const vector<AugDiv>&ads,const Caps&caps){I g=env,v2=M&-M,e=min(u,v2==4?0LL:v2==8?1LL:3LL);for(auto ad:ads){auto d=ad.d;if(ad.oddFaithful)continue;I cap=d.a+min(u,d.a),g0=d.h*max(1LL,cd(max(0LL,env-cap),d.h));if(d.p2>1)g0=max(g0,d.h*max(1LL,cd(max(0LL,env-cap-e),d.h/d.p2)));
 if(d.h%2){I minbins=env+1;for(I a=0;a<=d.a;a++){I ac=a+min(u,a)+1,L=ad.cap;if(ad.primeIndex>=0)L=min(L,caps.cond[ad.primeIndex][a]);L=max(1LL,L);for(I t=0;t<=3;t++){I self=t?min(d.h,ac+t*(d.h-1)):min(d.h,ac);I pairs=cd(max(0LL,env+1-self),2*L);minbins=min(minbins,max(1LL,t+2*pairs));}}g0=max(g0,d.h*minbins);}
 g=min(g,g0);}return max(2LL,g);}
I weak(I n){return n>=2?3+n*(n-1)/2:n+1;}
I val2(I M){I a=0;while(M%2==0){a++;M/=2;}return a;}
I gcore(I x,I R4,I exc,const vector<Div>&ds){I env=2*x,g=env;for(auto d:ds){I cap=2*(d.a/2),p4=max(d.p2,R4/(d.q&-d.q));assert(d.h%p4==0);I g0=d.h*max(1LL,cd(max(0LL,env-cap),d.h));if(p4>1)g0=max(g0,d.h*max(1LL,cd(max(0LL,env-cap-exc),d.h/p4)));g=min(g,g0);}return max(2LL,g);}
I qcore(I x,const vector<Div>&ds){I q=1;for(auto d:ds)if(2*x<=d.a)q=max(q,d.q);return q;}
// Lower bound for |X+{0,v}|, using exact distance layers.
I exactgain(I z,I env,I g,I Hmin){
 I lim=Hmin-1, gain=0;
 auto test=[&](I L){if(L<=0||L>lim||L<z)return;I W=L;if(L>env){I v=L-env,k=v/g,r=v%g;W=env+g*k*(k+3)/2+r*(k+2);}gain=max(gain,cd(z*(L-z+1),W));};
 test(min(lim,env));for(I L=env+g;L<=lim;L+=g)test(L);test(lim);return gain;
}
bool exactcross(I m,I M,I u,I ell,I budget,const vector<Div>&ds,const vector<AugDiv>&ads,const Caps&caps){I z=ell?max(F(ell),weak(ell)):1,amax=maxa(ds);for(I i=ell;i<budget&&4*z<=M;i++){I j=i-ell,del=min(u+ell,j),env=m+u-2*del-2*((j-del)/2),x=m-i,g=envelope_g(M,env,u,ads,caps),q=x>amax?1:2;z=max(step2(z,x,g,i,amax),z+exactgain(z,env,g,M/q));}return 4*z>M;}
bool exactcore(I m,I M,I u,I budget,I R4,I Rq,const vector<Div>&ds){I k=(m-u)/2;if(budget<4)return false;if(m-u>M/R4+Rq-2)return true;for(I ell=0;ell<=min(k,budget/2);ell++){I z=max(F(ell),weak(ell));for(I i=ell;i<min(k,budget/2)&&R4*z<=M;i++){I x=k-i,q=qcore(x,ds);if(2*q>R4)break;I g=gcore(x,R4,Rq-1,ds),d=4*z+g-2,zp=cd(z,q);I gain=max({min(cd(zp+1,2),cd(x+2,4)),z<=x+1?cd(z*(x-z+1),x):0,cd(8*g*z*z,d*d),exactgain(z,2*x,g,M/q)});z=max({z+gain,F(i+1),weak(i+1)});}if(R4*z>M)return true;}return false;}
int main(){
 I oldrows=0, typeRows=0, pass=0, res=0, asym=0,maxm=0,maxM=0,maxu=0;
 for(I m=11;m<=173;m++){
  I low=cd(max(F(m-1)+1,4*(m+1)),4)*4,high=min(10080LL,4*(F(m)-1)/3);
  for(I M=low;M<=high;M+=4){auto ds=getdivs(m,M);I lo=-1,hi=m+1;while(hi-lo>1){I mid=(lo+hi)/2;if(impossible(m,M,mid,ds))lo=mid;else hi=mid;}I budget0=min({lo,m-maxa(ds),m-1});
   vector<I> us;for(I u=m%2;u<=m;u+=2){bool ok=false;for(I ell=0;ell<=min((m-u)/2,budget0);ell++)if(cross_interval(m,M,u,u,ell,budget0,ds)){ok=true;break;}if(!ok)us.push_back(u);}
   if(us.empty())continue;oldrows+=us.size();auto caps=getcaps(m,M,ds);auto ads=augdivs(m,M,ds,caps);I l=-1,h=m+1;while(h-l>1){I mid=(l+h)/2;if(impossible2(m,M,mid,ds,caps))l=mid;else h=mid;}I budget=min({l,m-maxa3(ds),m-1});
   for(I u:us){bool ok=false;for(I ell=0;ell<=min((m-u)/2,budget);ell++)if(exactcross(m,M,u,ell,budget,ds,ads,caps)){ok=true;break;}I v=val2(M);
    for(I a=v-1;a>=(v+1)/2;a--){I bb=v-a,R4=1LL<<(min(2LL,a)+min(2LL,bb)),Rq=1LL<<((a>2)+(bb>2));typeRows++;
      if(ok||(R4>4&&exactcore(m,M,u,l,R4,Rq,ds))){pass++;continue;}res++;if(u>0)asym++;maxm=max(maxm,m);maxM=max(maxM,M);maxu=max(maxu,u);cout<<m<<" "<<M<<" "<<u<<" "<<l<<" "<<a<<" "<<bb<<"\n";
    }
   }
  }
 }
 cerr<<"old singleton profiles "<<oldrows<<" typed "<<typeRows<<" excluded "<<pass<<" residual "<<res<<" asymmetric "<<asym<<" maxm "<<maxm<<" maxM "<<maxM<<" maxu "<<maxu<<"\n";
 assert(oldrows==26771&&res<=433&&asym<=380&&maxm<=48&&maxM<=616);
}
