// A7: reverse complement-dilation bounds with T-pair and reflection capacities.
// Include the exact N-specific budget and gap helpers from WholeEnvelope7.
#define main whole_envelope_main
#include "WholeEnvelope7.cpp"
#undef main
#include <set>
struct Ball{
 int M,e,gap;vector<int>K,V;
 Ball(const Row&r,int p,int u):M(r.M),e(2*(p+u)+1),gap(M){
  vector<pair<int,int>>slopes{{e-1,0}};
  for(auto &z:r.D){int h=z.h,q=z.q,best=q;if(q<=3)continue;
   for(int a=0;a<=z.am;++a){int o=min(2*a+1,a+u+1);for(int eps=0;eps<=(q%2==0);++eps){
    int hi=min(p+u,(q-2-eps)/2);if(hi<1)continue;
    auto enough=[&](int k){int C=1+eps+2*k;if(h%2==0)return min(C*h/2+1,min(o,h/2+1)+eps*(h/2+1)+k*h)>=e;return (eps?h:min(o,h))+2*r.maxbins(z,a,k)>=e;};
    if(!enough(hi))continue;
    int lo=1;while(lo<hi){int md=(lo+hi)/2;if(enough(md))hi=md;else lo=md+1;}best=min(best,1+eps+2*lo);
   }}if(best<q){int g=(best-1)*h;gap=min(gap,g);slopes.push_back({g,h-1});}
  }
  K={0,e-1};for(int j=2;K.back()<M-1;++j){int k=M-1;for(auto [a,b]:slopes)k=min(k,j*a+b);K.push_back(max(K.back(),k));assert(j<=M);}
  V=K;if(e<=M/2&&gap>e+1){V={0,e-1};for(int j=2;V.back()<M-1;++j){int k=V.back()>=M-2?M-1:min(M-2,j*(e+1)-3);V.push_back(max(V.back(),k));assert(j<=M);}}
 }
};
struct BoundStats{ll tests=0,prefix=0,total=0,matching=0,parity=0,pairtotal=0,other=0;};
// Return whether an aperiodic centrally symmetric T-separated X of size x
// can obey these two maximum generator boundaries and guaranteed word balls.
bool feasible(int M,int x,int p,int u,int ap,int au,const vector<int>&ball,BoundStats&st){
 ++st.tests;if((p&&ap<1)||(u&&au<1)){++st.other;return false;}
 ap=min(ap,x);au=min(au,x);int alpha=max(p?ap:0,u?au:0),k=0,k0=0,wrong=x%2;ll W=0,total=0;
 vector<pair<int,int>> runs{{0,1}}; // (charge, multiplicity), includes shift zero
 auto add=[&](int count,int cost){if(!count)return true;int t=min(count,max(0,2*x-1-k0));W+=1LL*t*cost;k0+=t;if(1LL*x*(k0-x+1)>W)return false;k+=count;cost=min(cost,x);total+=1LL*cost*count;wrong+=(cost%2!=x%2)*count;if(runs.back().first==cost)runs.back().second+=count;else runs.push_back({cost,count});return true;};
 vector<pair<int,int>>first;if(p)first.push_back({ap,2*p});if(u)first.push_back({au,2*u});sort(first.begin(),first.end());for(auto [a,n]:first)if(!add(n,a)){++st.prefix;return false;}assert(k==ball[1]);
 for(int j=2;j<(int)ball.size();++j){if(!add(ball[j]-k,j*alpha)){++st.prefix;return false;}}assert(k==M-1);
 ll goal=1LL*x*(M-x);if(total<goal){++st.total;return false;}
 // Reflection pairs all intersection points except one possible fixed point.
 // Exactly x shifts have odd intersection size, since doubling is injective on X.
 if(total-abs(wrong-x)<goal){++st.parity;return false;}
 // The antipodal pair of shifts has lambda(g)+lambda(g+t)=x+lambda_piX(pi(g)).
 // In the quotient of size M/2, 0<=lambda_piX<=min(x,M/2-x).
 int i=0,j=runs.size()-1,l=runs[i].second,h=runs[j].second,left=M/2,cap=min(2*x,M/2);ll pairtotal=0;
 while(left){int n=min({l,h,left}),sum=runs[i].first+runs[j].first;if(sum<x){++st.matching;return false;}pairtotal+=1LL*n*min(cap,sum);left-=n;l-=n;h-=n;if(!l&&left)l=runs[++i].second;if(!h&&left)h=runs[--j].second;}
 if(pairtotal<goal){++st.pairtotal;return false;}return true;
}
struct Result{int depth,root,states;BoundStats st;};
Result runDP(const Row&r){
 int m=r.m,M=r.M,q=M/2,d=r.d,b=m;
 // All deletions of at most b actual terms preserve full quotient modulo T.
 // If the residual projected stabilizer lifts to even H=2h, then
 // multiplicity <=h and at least m-r-a nonzero copies remain.
 for(auto&z:r.D)if(z.h%2==0){int h=z.h/2,c=0;while(c<=m&&Z(c,h)<z.q)++c;b=min(b,m-z.am-c);}
 b=max(0,min(m-1,b));Result out{b,d,0,{}};if(!b)return out;
 vector<set<int>>states(b+1);states[0].insert(r.p);
 for(int k=0;k<b;++k)for(int p:states[k]){int u=m-k-2*p;if(p)states[k+1].insert(p-1);if(u)states[k+1].insert(p);}
 map<int,int>next,now;
 for(int k=b;k>=0;--k){now.clear();int n=m-k,lo=d+F(k)-1;for(int p:states[k]){++out.states;int u=n-2*p,hi=k?min(q,M-F(n)):d;assert(u>=0);
   if(k<b){if(p)hi=min(hi,next.at(p-1)-1);if(u)hi=min(hi,next.at(p)-1);}
   if(lo>hi){now[p]=-1;continue;}if(k==b){now[p]=hi;continue;}
   Ball ball(r,p,u);int v=-1,ap0=p?next.at(p-1):0,au0=u?next.at(p):0;
   for(int x=hi;x>=lo;--x){bool noAP=x+Q(p+u)+Q(p)+1>M;auto&shell=noAP?ball.V:ball.K;
    if(feasible(M,x,p,u,ap0-x,au0-x,shell,out.st)){v=x;break;}}
   now[p]=v;
  }swap(now,next);
 }
 out.root=next.at(r.p);return out;
}
int main(){string line;ll rows=0,ns=0,closed=0,closedN=0,states=0;BoundStats all;while(getline(cin,line)){if(line.empty()||line[0]=='#')continue;istringstream in(line);int m,M,u,N;if(!(in>>m>>M>>u))return 2;vector<int>left;while(in>>N){++ns;Row r(m,M,u,N);auto v=runDP(r);states+=v.states;all.tests+=v.st.tests;all.prefix+=v.st.prefix;all.total+=v.st.total;all.matching+=v.st.matching;all.parity+=v.st.parity;all.pairtotal+=v.st.pairtotal;all.other+=v.st.other;if(v.root>=r.d)left.push_back(N);else{++closedN;cerr<<"closed "<<m<<' '<<M<<' '<<u<<' '<<N<<" depth="<<v.depth<<" states="<<v.states<<" tests="<<v.st.tests<<'\n';}}
 ++rows;if(left.empty())++closed;else{cout<<m<<'\t'<<M<<'\t'<<u;for(int n:left)cout<<'\t'<<n;cout<<'\n';}}
 cerr<<"SUMMARY rows="<<rows<<" N="<<ns<<" closed="<<closed<<" closedN="<<closedN<<" states="<<states<<" tests="<<all.tests<<" prefix="<<all.prefix<<" total="<<all.total<<" matching="<<all.matching<<" parity="<<all.parity<<" pairtotal="<<all.pairtotal<<" other="<<all.other<<'\n';}
