// Exact complete-layer Pareto profiles and one-missing-edge cap by color budget.
struct ArmProf {I arm,val;W w;bool multi;};
struct ArmState {I incomplete=0,full=0;vector<ArmProf> f;};
struct ArmTable {int N;vector<ArmState> tab;ArmTable(int N):N(N),tab((N+1)*(N+1)*(N+1)){
 for(int s=1;s<=N;s++)for(int x=1;x<=s;x++){int y=s-x;for(int a=1;a<=x;a++){
  auto &z=get(x,y,a);if(x==a&&y==0){z.f.push_back({a,a,{a},false});z.full=a;continue;}vector<ArmProf> cand;
  for(int b=1;b<=y;b++){const auto &t=get(y,x-a,b);if(!t.full)continue;
   if(a>1)z.incomplete=max(z.incomplete,I(a)+(I(a)*b-1)*(t.full/b));
   if(t.incomplete)z.incomplete=max(z.incomplete,I(a)+a*t.incomplete);
   for(const auto &v:t.f){W w={a};w.insert(w.end(),v.w.begin(),v.w.end());I arm=a*(1+v.arm),val=v.val+arm+b*c2(a)+a*c2(b);assert(val==score(w));cand.push_back({arm,val,move(w),v.multi});}
  }
  sort(cand.begin(),cand.end(),[](auto &a,auto&b){return a.arm!=b.arm?a.arm>b.arm:a.val>b.val;});I best=-1;
  for(size_t k=0;k<cand.size();){size_t l=k+1;while(l<cand.size()&&cand[l].arm==cand[k].arm&&cand[l].val==cand[k].val)l++;if(cand[k].val>best){best=cand[k].val;auto v=move(cand[k]);v.multi|=l>k+1;z.full=max(z.full,v.arm);z.f.push_back(move(v));}k=l;}
  assert(z.incomplete<=z.full);
 }}}
 ArmState &get(int x,int y,int a){return tab[(x*(N+1)+y)*(N+1)+a];}
 const ArmState &get(int x,int y,int a)const{return tab[(x*(N+1)+y)*(N+1)+a];}
};
struct SplitF:Split {const ArmTable &AT;SplitF(int p,int q,const Tables&T,const PTable&PT,const Mat&M,const Small&SM,Local&LOC,I K,bool special,const ArmTable&AT):Split(p,q,T,PT,M,SM,LOC,K,special),AT(AT){
 for(int i=0;i<=p;i++)for(int j=0;j<=q;j++)for(int h=0;h<2;h++)for(int a=1;a<=(h?j:i);a++){auto &C=cut[id(i,j,h,a)];for(int b=1;b<(int)C.size();b++)if(!C[b])C[b]=frontcut(i,j,h,a,b);}
 }
 bool frontcut(int i,int j,int h,int a,int b){int s=i+j,t=n-s;int x0=h?j:i,x1=h?i:j,y0=h?p-i:q-j,y1=h?q-j:p-i;auto&X=AT.get(x0,x1,a);auto&Y=AT.get(y0,y1,b);assert(X.full==a*PT.F[x1][x0-a]&&Y.full==b*PT.F[y1][y0-b]);if(!X.full||!Y.full)return true;
  I u=X.incomplete,v=Y.incomplete,ex=u?ub(x0,x1,a,b,u,t):0,ey=v?ub(y0,y1,b,a,v,s):0;
  if(u&&v&&u*v+ex+ey>=K)return false;
  for(auto &x:X.f){I sx=x.val+b*c2(a);if(v&&x.arm*v+sx+ey>=K)return false;}
  for(auto &y:Y.f){I sy=y.val+a*c2(b);if(u&&u*y.arm+ex+sy>=K)return false;}
  auto c=canon(n),r=c;reverse(r.begin(),r.end());
  for(auto &x:X.f)for(auto &y:Y.f){I val=x.arm*y.arm+x.val+y.val+b*c2(a)+a*c2(b);if(val>=K){if(!special||val>K||x.multi||y.multi)return false;W w=x.w;reverse(w.begin(),w.end());w.insert(w.end(),y.w.begin(),y.w.end());if(w!=c&&w!=r)return false;}}
  return true;
 }
};
bool testf(int p,int q,const Tables&T,const PTable&PT,const Mat&M,const Small&SM,Local&LOC,const ArmTable&AT,I K,bool special=false){int n=p+q;SplitF S(p,q,T,PT,M,SM,LOC,K,special,AT);auto [x,y]=S.roots(0,0,false);I target=2*K-n;while(p*x+q*y>=target){auto [u,v]=S.roots(x,y,true);u=min(u,x);v=min(v,y);if(u==x&&v==y)return false;x=u;y=v;}return true;}
