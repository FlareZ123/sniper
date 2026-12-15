// A12: factorized classical prefix via exact hidden-run moment envelopes.
namespace moment12 {
using U=uint64_t;using X=__uint128_t;
constexpr U D=1u<<16,Q0=1u<<16;
struct Env{U mass=0;vector<U> lo,hi;vector<vector<U>> loD,hiD;};
vector<Env> envs;int massfd=-1;vector<U> offs;
string decimal(X x){if(!x)return "0";string s;while(x){s.push_back('0'+x%10);x/=10;}reverse(s.begin(),s.end());return s;}
int lead(unsigned m){int r=0;while(r<G&&(m>>r&1))r++;return r;}
void prepare_env(){
 assert(G>=0&&G<=10&&t<=11&&n<=20);envs.resize(min(t,G)+1);
 vector<vector<pair<int,int>>> tr(1u<<G);vector<int> run(1u<<G);
 for(unsigned m=0;m<(1u<<G);m++){run[m]=lead(m);int y=-1;for(int a=0;a<G;a++){if(!(m>>a&1))y=a;if(y>=0){int z=m|(1<<y);if(tr[m].empty()||tr[m].back().first!=z)tr[m].emplace_back(z,1);else tr[m].back().second++;}}}
 for(int h=0;h<=min(t,G);h++){
  int b=t-h;auto &E=envs[h];E.lo.assign(h+1,0);E.hi.assign(h+1,0);E.loD.assign(h+1,vector<U>(b,0));E.hiD=E.loD;
  vector<int> e(h+1);map<vector<int>,X> M;
  function<void(int,int)> gen=[&](int k,int left){if(k<=h){for(int j=0;j<=left;j++){e[k]=j;gen(k+1,left-j);}return;}
   vector<X> v(1u<<G),w(v.size());v[0]=1;
   for(int a=1;a<=h;a++){fill(w.begin(),w.end(),0);for(unsigned m=0;m<v.size();m++)if(v[m])for(auto[z,c]:tr[m])w[z]+=v[m]*c;for(unsigned m=0;m<w.size();m++)if(w[m])for(int j=0;j<e[a];j++)w[m]*=run[m];v.swap(w);}
   X z=0;for(auto u:v)z+=u;M[e]=z;
  };gen(1,b);vector<int> zero(h+1);assert(M.at(zero)>0&&M.at(zero)<=UINT64_MAX);E.mass=U(M.at(zero));
  for(int k=1;k<=h;k++){E.lo[k]=UINT64_MAX;E.hi[k]=0;fill(E.loD[k].begin(),E.loD[k].end(),UINT64_MAX);if(!b){E.lo[k]=E.hi[k]=0;continue;}
   for(auto &[a,m]:M)if(m){int tot=accumulate(a.begin(),a.end(),0);if(tot>=b||any_of(a.begin()+k+1,a.end(),[](int z){return z!=0;}))continue;auto z=a;z[k]++;X q=M.at(z)*D;U l=q/m,u=(q+m-1)/m;assert(l<=u&&u<=U(k)*D);E.lo[k]=min(E.lo[k],l);E.hi[k]=max(E.hi[k],u);E.loD[k][tot]=min(E.loD[k][tot],l);E.hiD[k][tot]=max(E.hiD[k][tot],u);}
   assert(E.lo[k]!=UINT64_MAX&&E.lo[k]<=E.hi[k]);for(int j=0;j<b;j++)assert(E.loD[k][j]!=UINT64_MAX&&E.loD[k][j]<=E.hiD[k][j]);
  }
  printf("# prefix moment h=%d b=%d mass=%llu lo=",h,b,(unsigned long long)E.mass);for(int k=0;k<=h;k++)printf("%s%llu",k?",":"",(unsigned long long)E.lo[k]);printf(" hi=");for(int k=0;k<=h;k++)printf("%s%llu",k?",":"",(unsigned long long)E.hi[k]);puts("");
 }
 fflush(stdout);
}
void disk(bool write,void*buf,size_t bytes,U off){char*p=(char*)buf;while(bytes){size_t chunk=min<size_t>(bytes,1u<<29);ssize_t z=write?pwrite(massfd,p,chunk,off):pread(massfd,p,chunk,off);if(z<0&&errno==EINTR)continue;if(z<=0){perror("prefix masses");abort();}p+=z;off+=z;bytes-=z;}}
inline U rounded(U v,U wt){X z=X(v)*wt+(sgn<0?D-1:0);z/=D;assert(z<=UINT64_MAX);return U(z);}
vector<U> mass_coarse(int S){
 int h=t-pc(S);assert(h>=0&&h<int(envs.size()));const auto&E=envs[h];auto&rcoef=sgn>0?E.lo:E.hi;vector<U> cur(1,Q0),next;
 for(int p=0;p<t;p++){
  int T=S&((1<<p)-1),b=pc(T),k=p-b;bool vis=S>>p&1;int N=T|(vis<<p);auto &src=plans[p][T],&dst=plans[p+1][N];assert(cur.size()==src.cells);next.assign(dst.cells,0);
  for(size_t i=0;i<rows[b].size();i++){
   auto&r=rows[b][i];int detail=src.k[i],P=src.off[i+1]-src.off[i];const U*v=cur.data()+src.off[i];
   if(!vis){int l=dst.k[i];assert(l<=detail);U*out=next.data()+dst.off[i];const uint32_t*map=l<detail?hm[b][detail][l].data():nullptr;for(int a=0;a<P;a++)out[map?map[a]:a]+=v[a];}
   else for(int j=0;j<r.nh;j++){int target=r.target[j],l=dst.k[target];const Pair*map=mp[b][detail][l][r.rank[j]];assert(map);U*out=next.data()+dst.off[target];U wt=U(r.gaps[j])*D+(j+1==r.nh?rcoef[k]:0);for(int a=0;a<P;a++)out[map[a].newest]+=rounded(v[a],wt);}
  }
  cur.swap(next);
 }
 return cur;
}
// Track the number of chosen redirects in the product expansion. A redirect
// fills the last visible hole, hence the degree is bounded by the occupied
// top run and the number of visible arrivals following the first hidden one.
struct DPlan{vector<size_t> off;vector<int> cap;};
DPlan degree_plan(int p,int S){int b=pc(S),after=0;unsigned hiddenbits=((1u<<p)-1)^S;if(hiddenbits)after=pc(S&~((1u<<(__builtin_ctz(hiddenbits)+1))-1));auto&P=plans[p][S];DPlan A;A.off.resize(rows[b].size()+1);A.cap.resize(rows[b].size());for(size_t i=0;i<rows[b].size();i++){int run=0,m=rows[b][i].m;while(run<L&&(m>>(L-1-run)&1))run++;A.cap[i]=min(after,run);A.off[i+1]=A.off[i]+size_t(A.cap[i]+1)*(P.off[i+1]-P.off[i]);}return A;}
vector<U> mass_degree(int S){
 int h=t-pc(S);assert(h>=0&&h<int(envs.size()));if(h==0)return mass_coarse(S);const auto&E=envs[h];auto&rcoef=sgn>0?E.loD:E.hiD;vector<U> cur(1,Q0),next;DPlan A=degree_plan(0,0);
 for(int p=0;p<t;p++){
  int T=S&((1<<p)-1),b=pc(T),k=p-b;bool vis=S>>p&1;int N=T|(vis<<p);auto &src=plans[p][T],&dst=plans[p+1][N];DPlan B=degree_plan(p+1,N);assert(cur.size()==A.off.back());next.assign(B.off.back(),0);
  for(size_t i=0;i<rows[b].size();i++){
   auto&r=rows[b][i];int detail=src.k[i],P=src.off[i+1]-src.off[i];const U*v=cur.data()+A.off[i];int cap=A.cap[i];
   if(!vis){int l=dst.k[i],P2=dst.off[i+1]-dst.off[i];assert(l<=detail&&B.cap[i]>=cap);U*out=next.data()+B.off[i];const uint32_t*map=l<detail?hm[b][detail][l].data():nullptr;for(int d=0;d<=cap;d++)for(int a=0;a<P;a++)out[size_t(d)*P2+(map?map[a]:a)]+=v[size_t(d)*P+a];}
   else for(int j=0;j<r.nh;j++){int target=r.target[j],l=dst.k[target],P2=dst.off[target+1]-dst.off[target];const Pair*map=mp[b][detail][l][r.rank[j]];assert(map&&B.cap[target]>=cap);U*out=next.data()+B.off[target];bool redirect=k>0&&j+1==r.nh;for(int d=0;d<=cap;d++){U wt=redirect?rcoef[k][d]:0;if(wt)assert(B.cap[target]>=d+1);for(int a=0;a<P;a++){U z=v[size_t(d)*P+a];int q=map[a].newest;out[size_t(d)*P2+q]+=z*r.gaps[j];if(wt)out[size_t(d+1)*P2+q]+=rounded(z,wt);}}}
  }
  cur.swap(next);A=move(B);
 }
 auto &P=plans[t][S];vector<U> result(P.cells,0);int b=pc(S);for(size_t i=0;i<rows[b].size();i++){int z=P.off[i+1]-P.off[i];for(int d=0;d<=A.cap[i];d++)for(int a=0;a<z;a++)result[P.off[i]+a]+=cur[A.off[i]+size_t(d)*z+a];}return result;
}
vector<U> mass_for(int S){return getenv("MOMENT_DEGREE")?mass_degree(S):mass_coarse(S);}
void build(){prepare_env();X cap=Q0;for(int i=0;i<t;i++)cap*=n;assert(cap<=UINT64_MAX);char tmp[]="/tmp/prefixmass12-XXXXXX";massfd=mkstemp(tmp);assert(massfd>=0);assert(unlink(tmp)==0);offs.resize((1u<<t)+1);U pos=0;for(int S=0;S<(1<<t);S++){offs[S]=pos;pos+=plans[t][S].cells*sizeof(U);}offs[1<<t]=pos;assert(ftruncate(massfd,pos)==0);
#pragma omp parallel for schedule(dynamic,1)
 for(int S=0;S<(1<<t);S++)if(feasible(t,S)){auto v=mass_for(S);assert(v.size()==plans[t][S].cells);disk(true,v.data(),v.size()*sizeof(U),offs[S]);posix_fadvise(massfd,offs[S],v.size()*sizeof(U),POSIX_FADV_DONTNEED);}
 assert(fdatasync(massfd)==0);posix_fadvise(massfd,0,0,POSIX_FADV_DONTNEED);printf("# moment mass file bytes=%llu scale=%llu degree=%d\n",(unsigned long long)pos,(unsigned long long)Q0,getenv("MOMENT_DEGREE")?1:0);fflush(stdout);
}
X anchor(int k){assert(massfd>=0);X total=0;
#pragma omp parallel
 {X subtotal=0;
#pragma omp for schedule(dynamic,1)
  for(int S=0;S<(1<<t);S++)if(feasible(t,S)){auto&v=layers[t][S];vector<U> mass(min<size_t>(v.size(),1u<<18));X z=0;for(size_t i=0;i<v.size();i+=mass.size()){size_t m=min(mass.size(),v.size()-i);disk(false,mass.data(),m*sizeof(U),offs[S]+i*sizeof(U));for(size_t j=0;j<m;j++)z+=X(mass[j])*abs(decode(v[i+j]));}subtotal+=z*envs[t-pc(S)].mass;posix_fadvise(massfd,offs[S],v.size()*sizeof(U),POSIX_FADV_DONTNEED);}
#pragma omp critical
 total+=subtotal;
 }printf("# moment anchor k=%d scale=%llu numerator=%s\n",k,(unsigned long long)Q0,decimal(total).c_str());fflush(stdout);return total;}
void done(){if(massfd>=0){assert(close(massfd)==0);massfd=-1;}}
}
