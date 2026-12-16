// Joint interval-capacity transport replay for unresolved quotient profiles.
#define main quotient_main
#include "rank5_quotient_agent6.cpp"
#undef main
#include <numeric>
struct Deadline {int hi;ll mass;bool operator<(const Deadline&b)const{return hi>b.hi;}};
ll capacities[S];
void init_caps(){const int c[]={12,53,70,30,3};for(int k=0;k<S;++k)for(int j=0;j<=4&&j<=k;++j){ll n=k-j+3;capacities[k]+=c[j]*n*(n-1)*(n-2)/6;}}
// Maximum amount assignable to the destination subset, with interval eligibility.
ll rank_subset(const vector<Range>&ranges,int d,uint64_t mask){
 priority_queue<Deadline> q;int at=0;ll total=0;
 for(int k=0;k<=d;++k)if(mask>>k&1){
  while(at<int(ranges.size())&&ranges[at].lo<=k){q.push({ranges[at].hi,ranges[at].count});++at;}
  while(!q.empty()&&q.top().hi<k)q.pop();
  ll cap=capacities[d-k];while(cap&&!q.empty()){auto z=q.top();q.pop();if(z.hi<k)continue;ll take=min(cap,z.mass);cap-=take;total+=take;z.mass-=take;if(z.mass)q.push(z);}
 }
 return total;
}
ll joint_pass=0,joint_calls=0;
bool joint(const H&h,int a,int b,Moment A,Moment B,int L,I e,int shift,Context&ctx){
 ++joint_calls;ctx.build(h);int d=h.d,s=L-1;I delta=I(shift)*(T/4);array<I,S> f;
 for(int j=0;j<=d;++j){I t=I(j+s)*T-delta;I dist=max({I(0),A.lo-t,t-B.hi});I g=dist*dist+I(j-d-1)*T*T;f[j]=g*(g>=0?powers[a].lo[j]:powers[b].hi[j]);}
 vector<int> order(d+1);iota(order.begin(),order.end(),0);sort(order.begin(),order.end(),[&](int i,int j){return f[i]<f[j];});
 ll mass=0;for(int j=0;j<=d;++j)mass+=h.c[j];I sum=0;ll prev=0;uint64_t mask=0;
 for(int k:order){mask|=uint64_t(1)<<k;ll r=rank_subset(ctx.ranges,d,mask);assert(r>=prev&&r<=mass);sum+=I(r-prev)*f[k];prev=r;if(prev==mass)break;}
 if(prev<mass)return true; // no feasible tail with these necessary conditions
 I ex=e+4*delta*delta-4*I(T)*T*(d+L);I left=ex*(ex>=0?B.Zhi:A.Zlo)*W;
 I right=4*sum*(sum>=0?powers[a].lo[s]:powers[b].hi[s]);return left<right;
}
bool interval_joint(const H&h,int a,int b,Moment A,Moment B,int L,int dep,Context&ctx){
 ++nodes;deepest=max(deepest,ll(dep));I delta=B.hi-A.lo;assert(delta>=0);I DD=delta*delta;
 I e=maxquad4(A.E,B.E,DD),v=maxquad4(A.V,B.V,DD);
 I alpha=I(L-1)*T-B.hi;I m=alpha>=-T/2?alpha*(alpha+T):-I(T)*T/4;I k=powers[b].hi[L-1];assert(k<W);
 I excess=e-4*I(T)*T*(h.d+L);
 if(excess*(W-k)+k*max(I(0),v-4*m)<0)return true;
 if(a>0&&b-a<=1024){for(int sh:{0,-4,-8,-16,-24,-32,-40,-48,-2,-6,-12,-20,-28,-36,-44})if(tangent(h,a,b,A,B,L,e,sh,0,ctx)){++tangent_pass;return true;}}
 if(a>0&&b-a<=256){for(int sh:{0,-1,-2,-4,-6,-8,-12,-16,-24,-32,-40,-48})if(tangent(h,a,b,A,B,L,e,sh,1,ctx)){++cap_pass;return true;}}
 if(a>0&&b-a<=32){for(int sh:{0,-1,-2,-3,-4,-6,-8,-12,-16,-24,-32,-40,-48})if(tangent(h,a,b,A,B,L,e,sh,2,ctx)){++basis_pass;return true;}}
 if(a>0&&b-a<=4){for(int sh:{0,-1,-2,-3,-4,-5,-6,-7,-8,-10,-12,-14,-16,-20,-24,-28,-32,-36,-40,-44,-48,1,2,3,4})if(joint(h,a,b,A,B,L,e,sh,ctx)){++joint_pass;return true;}}
 if(b-a<=1)return false;
 int mid=(a+b)/2;Moment C=moment(h,mid);return interval_joint(h,a,mid,A,C,L,dep+1,ctx)&&interval_joint(h,mid,b,C,B,L,dep+1,ctx);
}
int main(int argc,char**argv){
 assert(argc>=3);L=stoi(argv[2]);assert(L>=2&&L<=24);init_caps();
 for(int z=0;z<=N;++z){auto&p=powers[z];p.lo[0]=p.hi[0]=W;for(int j=1;j<=MAXM;++j){p.lo[j]=p.lo[j-1]*z/N;p.hi[j]=(p.hi[j-1]*z+N-1)/N;p.ml[j]=j*p.lo[j];p.mh[j]=j*p.hi[j];p.ah[j]=j*j*p.hi[j];}}
 ifstream in(argv[1]);int count;in>>brank>>count;
 for(int c=0;c<count;++c){Core C;int A,R,B,K,u;in>>C.id>>C.p>>A>>R>>B>>K;for(int j=0;j<C.p;++j)in>>u;C.aut.resize(A,vector<int>(C.p));for(auto&a:C.aut)for(int&x:a)in>>x;C.terms.resize(R);for(auto&t:C.terms)in>>t.mask>>t.k>>t.c;C.words.resize(B);for(int&x:C.words)in>>x;C.bases.resize(K);for(auto&t:C.bases)in>>t.mask>>t.Ia>>t.Ea;cores.push_back(C);}
 string line;while(getline(cin,line)){if(line.rfind("FAIL ",0)!=0)continue;int id,M;char ch;istringstream ss(line.substr(5));ss>>id>>ch;size_t c=line.find(" M="),k=line.find(":",c);M=stoi(line.substr(c+3,k-c-3));istringstream ls(line.substr(k+1));auto&C=cores[id];vector<int> l(C.p);for(int&x:l)ls>>x;H h=poly(C,l,M);Context ctx{&C,&l};++tests;if(!interval_joint(h,0,ZMAX,moment(h,0),moment(h,ZMAX),L,0,ctx)){++failed;cout<<line<<"\n";}}
 cout<<"tests "<<tests<<" failed "<<failed<<" nodes "<<nodes<<" tangent_pass "<<tangent_pass<<" cap_pass "<<cap_pass<<" basis_pass "<<basis_pass<<" joint_pass "<<joint_pass<<" joint_calls "<<joint_calls<<" range_builds "<<range_builds<<" maxdepth "<<deepest<<"\n";return failed?1:0;
}
