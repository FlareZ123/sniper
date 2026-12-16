#!/usr/bin/env python3
"""Add finite-witness and moving-trial certificates to the pinned extension."""
from pathlib import Path
import hashlib,sys
assert len(sys.argv)==3
src=Path(sys.argv[1]).read_bytes()
assert hashlib.sha1(b'blob '+str(len(src)).encode()+b'\0'+src).hexdigest()=='0eebf289b828be85ec0ee5671afdca726721a932'
s=src.decode()
code=r'''
// A small finite principal Hankel negative witness, proposed at the midpoint.
// A negative leading four-by-four form on the lower w face also excludes all
// higher w by the global single-root theorem for D4. No numerical LDL sign
// is accepted without the outward Taylor evaluation of the actual form.
template<bool H> J<H> finiteform(const Box&b,const vector<double>&v){
 using A=J<H>;int n=v.size();A p=A::var(b.x[0],0),R=A::var(b.x[1],1),w=A::var(b.x[2],2),L=regime==0?64*w:(12+15*R)*w;
 int top=max(2*n+2,(n-1)*(n-1));vector<A> pw(top+1,A(1)),as(2*n+1),C(2*n+1);for(int k=1;k<=top;k++)pw[k]=pw[k-1]*p;
 for(int j=1;j<=2*n;j++)as[j]=1+(R-p)*pw[j-1];C[1]=1;
 for(int k=2;k<2*n;k++){A t=k<5?L/pw[5-k]:L*pw[k-5],u=1;for(int j=1;j<k;j++)u=u*(as[j]+t);C[k]=u;}
 A f=0;for(int i=0;i<n;i++)if(v[i]!=0)for(int j=0;j<=i;j++)if(v[j]!=0)f=f+A(I(i==j?1.:2.)*I(v[i])*I(v[j]))*pw[(i-j)*(i-j)]*C[i+j+1];return f;
}
bool finite_negative(Box b,int n,bool lowerface){
 if(lowerface)b.x[2]=I(b.x[2].l);Box c=b;for(int k=0;k<3;k++)c.x[k]=I(b.x[k].mid());
 double p=c.x[0].l,R=c.x[1].l,w=c.x[2].l,L=(regime==0?64:12+15*R)*w;vector<double>C(2*n),d(n),sc(n);C[1]=1;
 for(int k=2;k<2*n;k++){double u=1,t=L*pow(p,k-5);for(int j=1;j<k;j++)u*=1+(R-p)*pow(p,j-1)+t;C[k]=u;}
 DM l(n,vector<double>(n)),a=l;for(int i=0;i<n;i++){sc[i]=1/sqrt(C[2*i+1]);if(!isfinite(sc[i]))return false;}
 for(int i=0;i<n;i++)for(int j=0;j<=i;j++)a[i][j]=pow(p,(i-j)*(i-j))*C[i+j+1]*sc[i]*sc[j];
 vector<double>v;for(int i=0;i<n;i++){
  double pivot=a[i][i];for(int j=0;j<i;j++){double x=a[i][j];for(int k=0;k<j;k++)x-=l[i][k]*l[j][k];l[i][j]=x/l[j][j];pivot-=l[i][j]*l[i][j];}
  if(!isfinite(pivot))return false;
  if(pivot<0){v.assign(i+1,0);v[i]=1;for(int j=i-1;j>=0;j--){double x=-l[i][j];for(int k=j+1;k<i;k++)x-=l[k][j]*v[k];v[j]=x/l[j][j];}for(int j=0;j<=i;j++){v[j]*=sc[j];if(!isfinite(v[j])||abs(v[j])>0x1p40)return false;}break;}
  if(pivot<=0)return false;l[i][i]=sqrt(pivot);
 }
 if(v.empty())return false;
 auto fc=finiteform<false>(c,v),fb=finiteform<false>(b,v);if(fb.v.h<0)return true;
 array<I,3>delta;I test=fc.v;for(int k=0;k<3;k++){delta[k]=b.x[k]-c.x[k];test=test+fb.d[k]*delta[k];}if(test.h<0)return true;
 auto h=finiteform<true>(b,v);test=fc.v;for(int k=0;k<3;k++)test=test+fc.d[k]*delta[k];for(int i=0,k=0;i<3;i++)for(int j=0;j<=i;j++,k++)test=test+h.g[k]*(i==j?I(.5)*sq(delta[i]):delta[i]*delta[j]);return test.h<0;
}
// Signed Taylor polynomials on normalized variables t_k in [-1,1].
// All retained coefficients are interval enclosures, and rem is entrywise.
struct PMat{vector<array<int,3>>ex;vector<IM>co;IM rem;};
PMat pmat(const Model<true>&c,const Model<true>&b,const DM&S,const Box&box,bool derivative){
 int n=c.N;IM Z(n,vector<I>(n));PMat P;P.ex.push_back({0,0,0});for(int k=0;k<3;k++){array<int,3> e{};e[k]=1;P.ex.push_back(e);}if(!derivative)for(int i=0;i<3;i++)for(int j=0;j<=i;j++){array<int,3> e{};++e[i];++e[j];P.ex.push_back(e);}P.co.assign(P.ex.size(),Z);P.rem=Z;
 array<I,3>width;for(int k=0;k<3;k++)width[k]=I((box.x[k]-I(box.x[k].mid())).mag());
 for(int i=0;i<n;i++)for(int j=0;j<n;j++){
  auto&a=c.W[i][j];auto&z=b.W[i][j];P.co[0][i][j]=derivative?a.d[2]:a.v;
  for(int k=0;k<3;k++){I x=derivative?a.g[3+k]:a.d[k];P.co[k+1][i][j]=x*width[k];if(derivative)P.rem[i][j]=P.rem[i][j]+width[k]*I((z.g[3+k]-x).mag());}
  if(!derivative)for(int ii=0,k=0;ii<3;ii++)for(int jj=0;jj<=ii;jj++,k++){I w=width[ii]*width[jj]*(ii==jj?I(.5):I(1));P.co[4+k][i][j]=a.g[k]*w;P.rem[i][j]=P.rem[i][j]+w*I((z.g[k]-a.g[k]).mag());}
 }
 for(auto&x:P.co)x=congr(x,S);P.rem=congr(P.rem,S,true);return P;
}
int idx(const array<int,3>&e){return e[0]+5*e[1]+25*e[2];}
I trange(int k){if(!k)return I(1);return ((k%5)%2||((k/5)%5)%2||(k/25)%2)?I(-1,1):I(0,1);}
// Bounds for a trial polynomial u=e0+sum u_k*t_k; U has four point columns.
// Retain the entire residual and quadratic polynomial, including all products.
struct Trial{I energy,res,norm;};
Trial trial(const PMat&P,const DM&U,double err){
 int n=U.size();vector<I>ub(n);I norm2=0;
 for(int i=0;i<n;i++){for(int k=0;k<4;k++)ub[i]=ub[i]+I(abs(U[i][k]));norm2=norm2+sq(ub[i]);}
 I norm(sqrtup(norm2.h));vector<vector<I>>res(125,vector<I>(n));vector<bool>present(125);
 for(int k=0;k<(int)P.co.size();k++)for(int a=0;a<4;a++){
  auto e=P.ex[k];if(a)++e[a-1];int t=idx(e);present[t]=true;
  for(int i=0;i<n;i++)for(int j=0;j<n;j++)if(U[j][a]!=0&&!P.co[k][i][j].zero())res[t][i]=res[t][i]+P.co[k][i][j]*I(U[j][a]);
 }
 vector<I>energy(125);I r2=0,er=0;
 for(int t=0;t<125;t++)if(present[t])for(int a=0;a<4;a++){
  int t2=t+(a==1?1:a==2?5:a==3?25:0);for(int i=0;i<n;i++)if(U[i][a]!=0)energy[t2]=energy[t2]+res[t][i]*I(U[i][a]);
 }
 for(int i=0;i<n;i++){
  I r=0,err_i=0;for(int t=0;t<125;t++)if(present[t])r=r+res[t][i]*trange(t);for(int j=0;j<n;j++)err_i=err_i+I(P.rem[i][j].mag())*ub[j];er=er+ub[i]*err_i;if(i)r2=r2+sq(I(r.mag())+err_i);
 }
 I en=0;for(int t=0;t<125;t++)if(!energy[t].zero())en=en+energy[t]*trange(t);en=inflate(en,(er+I(err)*norm2).h);
 return {en,I(sqrtup(r2.h))+I(err)*norm,norm};
}
// Moving minimizer certificate. The proposed slopes are merely point numbers.
// The tail residual certifies both the minimized energy and derivative.
int moving_test(const Model<true>&c,const Model<true>&b,const DM&S,const Box&box,const IM&a,double delta,double err,double derr,int sh){
 if(!(delta>0))return 0;int n=c.N;PMat P=pmat(c,b,S,box,false);DM U(n,vector<double>(4));U[0][0]=1;for(int i=1;i<n;i++){U[i][0]=-P.co[0][i][0].mid();for(int k=1;k<4;k++)U[i][k]=-P.co[k][i][0].mid();for(double t:U[i])if(!isfinite(t)||abs(t)>0x1p20)return 0;}
 Trial v=trial(P,U,err);if(v.energy.h<0)return 2;if((I(v.energy.l)-sq(v.res)/I(delta)).l>0)return 1;if(sh==0)return 0;
 PMat D=pmat(c,b,S,box,true);Trial dv=trial(D,U,derr);double nd=0;for(int i=1;i<n;i++){I row=0;for(int j=1;j<n;j++){I t=0;for(int k=0;k<(int)D.co.size();k++)t=t+D.co[k][i][j]*trange(idx(D.ex[k]));row=row+I(t.mag())+I(D.rem[i][j].mag());}nd=max(nd,row.h);}
 I q=v.res/I(delta),upper=I(dv.energy.h)+I(2)*dv.res*q+(I(nd)+I(derr))*sq(q);return upper.h<0?3:0;
}
'''
anchor='int classify_one(Box b,int sh){'
assert s.count(anchor)==1
s=s.replace(anchor,code+'\n'+anchor)
old='k=sign(a,delta,r);if(k)return k;if(sh==0||delta<=0)return 0;'
assert s.count(old)==1
s=s.replace(old,'k=sign(a,delta,r);if(k)return k;int mv=moving_test(c2,v2,S,b,a,delta,err,derr,sh);if(mv)return mv;if(sh==0||delta<=0)return 0;')
old='int classify(Box b){int k=classify_one(b,1);'
assert s.count(old)==1
s=s.replace(old,'int classify(Box b){if(b.x[2].l>=.25&&finite_negative(b,4,true))return 2;if(b.x[2].h>=.25&&finite_negative(b,9,false))return 2;int k=classify_one(b,1);')
Path(sys.argv[2]).write_text(s)
