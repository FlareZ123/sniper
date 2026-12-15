// A12: factorized classical prefix via exact hidden-run moment envelopes.
namespace moment12 {
using U=uint64_t;using X=__uint128_t;
constexpr U D=1u<<16,Q0=1u<<16;
struct Env{U mass=0;vector<U> lo,hi;};
vector<Env> envs;int massfd=-1;vector<U> offs;
string decimal(X x){if(!x)return "0";string s;while(x){s.push_back('0'+x%10);x/=10;}reverse(s.begin(),s.end());return s;}
int lead(unsigned m){int r=0;while(r<G&&(m>>r&1))r++;return r;}
void prepare_env(){
 assert(G>=0&&G<=10&&t<=11&&n<=20);envs.resize(min(t,G)+1);
 vector<vector<pair<int,int>>> tr(1u<<G);vector<int> run(1u<<G);
 for(unsigned m=0;m<(1u<<G);m++){run[m]=lead(m);int y=-1;for(int a=0;a<G;a++){if(!(m>>a&1))y=a;if(y>=0){int z=m|(1<<y);if(tr[m].empty()||tr[m].back().first!=z)tr[m].emplace_back(z,1);else tr[m].back().second++;}}}
 for(int h=0;h<=min(t,G);h++){
  int b=t-h;auto &E=envs[h];E.lo.assign(h+1,0);E.hi.assign(h+1,0);
  vector<int> e(h+1);map<vector<int>,X> M;
  function<void(int,int)> gen=[&](int k,int left){if(k<=h){for(int j=0;j<=left;j++){e[k]=j;gen(k+1,left-j);}return;}
   vector<X> v(1u<<G),w(v.size());v[0]=1;
   for(int a=1;a<=h;a++){fill(w.begin(),w.end(),0);for(unsigned m=0;m<v.size();m++)if(v[m])for(auto[z,c]:tr[m])w[z]+=v[m]*c;for(unsigned m=0;m<w.size();m++)if(w[m])for(int j=0;j<e[a];j++)w[m]*=run[m];v.swap(w);}
   X z=0;for(auto u:v)z+=u;M[e]=z;
  };gen(1,b);vector<int> zero(h+1);assert(M.at(zero)>0&&M.at(zero)<=UINT64_MAX);E.mass=U(M.at(zero));
  for(int k=1;k<=h;k++){E.lo[k]=UINT64_MAX;E.hi[k]=0;if(!b){E.lo[k]=E.hi[k]=0;continue;}
   for(auto &[a,m]:M)if(m){int tot=accumulate(a.begin(),a.end(),0);if(tot>=b||any_of(a.begin()+k+1,a.end(),[](int z){return z!=0;}))continue;auto z=a;z[k]++;X q=M.at(z)*D;U l=q/m,u=(q+m-1)/m;assert(l<=u&&u<=U(k)*D);E.lo[k]=min(E.lo[k],l);E.hi[k]=max(E.hi[k],u);}
   assert(E.lo[k]!=UINT64_MAX&&E.lo[k]<=E.hi[k]);
  }
  printf("# prefix moment h=%d b=%d mass=%llu lo=",h,b,(unsigned long long)E.mass);for(int k=0;k<=h;k++)printf("%s%llu",k?",":"",(unsigned long long)E.lo[k]);printf(" hi=");for(int k=0;k<=h;k++)printf("%s%llu",k?",":"",(unsigned long long)E.hi[k]);puts("");
 }
 fflush(stdout);
}
void disk(bool write,void*buf,size_t bytes,U off){char*p=(char*)buf;while(bytes){size_t chunk=min<size_t>(bytes,1u<<29);ssize_t z=write?pwrite(massfd,p,chunk,off):pread(massfd,p,chunk,off);if(z<0&&errno==EINTR)continue;if(z<=0){perror("prefix masses");abort();}p+=z;off+=z;bytes-=z;}}
inline U rounded(U v,U wt){X z=X(v)*wt+(sgn<0?D-1:0);z/=D;assert(z<=UINT64_MAX);return U(z);}
vector<U> mass_for(int S){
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
void build(){prepare_env();X cap=Q0;for(int i=0;i<t;i++)cap*=n;assert(cap<=UINT64_MAX);char tmp[]="/tmp/prefixmass12-XXXXXX";massfd=mkstemp(tmp);assert(massfd>=0);assert(unlink(tmp)==0);offs.resize((1u<<t)+1);U pos=0;for(int S=0;S<(1<<t);S++){offs[S]=pos;pos+=plans[t][S].cells*sizeof(U);}offs[1<<t]=pos;assert(ftruncate(massfd,pos)==0);
#pragma omp parallel for schedule(dynamic,1)
 for(int S=0;S<(1<<t);S++)if(feasible(t,S)){auto v=mass_for(S);assert(v.size()==plans[t][S].cells);disk(true,v.data(),v.size()*sizeof(U),offs[S]);posix_fadvise(massfd,offs[S],v.size()*sizeof(U),POSIX_FADV_DONTNEED);}
 assert(fdatasync(massfd)==0);posix_fadvise(massfd,0,0,POSIX_FADV_DONTNEED);printf("# moment mass file bytes=%llu scale=%llu\n",(unsigned long long)pos,(unsigned long long)Q0);fflush(stdout);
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
