from pathlib import Path
s=Path('bounded.cpp').read_text()
old='bool comp(U A,U B,V q){return smod(B,q)&&gcd(A,2*U(q)-1)==1;}'
new='''// Sorted prime prefix: q|2p-1 iff q=2p-1, since p<q.
// This is identical to gcd(A,2q-1)=1 and gcd(B,q)=1.
bool comp(U A,U B,V q){
    const V t=2*q-1;
    for (unsigned p:ps) { if(q==2*V(p)-1 || (p!=2 && t%p==0))return false; }
    return true;
}'''
assert old in s;s=s.replace(old,new)
# add counters and reporting
s=s.replace('modpass=0,terminal=0;V hits=0;', 'modpass=0,terminal=0,jointnodes=0,jointq=0,jointc=0,jointj=0;V hits=0;')
s=s.replace('terminal+=s.terminal;hits+=s.hits;', 'terminal+=s.terminal;jointnodes+=s.jointnodes;jointq+=s.jointq;jointc+=s.jointc;jointj+=s.jointj;hits+=s.hits;')
s=s.replace('<<" hits="<<s.hits<<endl;', '<<" jointnodes="<<str(s.jointnodes)<<" jointq="<<str(s.jointq)<<" jointc="<<str(s.jointc)<<" jointj="<<str(s.jointj)<<" hits="<<s.hits<<endl;')
# strengthen exact known-product residue test, before expensive loops
old='U T=n/B;if(prev>=3){if(T%3==2||Q%3==0)return;if(T%3==1&&Q%3!=1)return;if(T%9==3||T%9==6){if(Q%3!=2)return;}}'
new='''U T=n/B;if(T%8!=(2*(Q%4)+7)%8)return;
 if(prev>=3){if(T%3==2||Q%3==0)return;if(T%3==1&&Q%3!=1)return;if(T%9==3||T%9==6){if(Q%3!=2)return;}}'''
assert old in s;s=s.replace(old,new)
# joint progression function, after lower_product (before dfs)
pos=s.index('void dfs(U A,U B,int r,size_t lo,U inL')
s=s[:pos]+'''// A joint lattice parametrizes both product and transformed product at once.
// For fixed c, m=2 (odd A) or 4 (even A), Q=Q0+mB*j, T=T0+mcA*j.
// For each possible smallest suffix q, the two divisibilities determine j
// modulo q*(2q-1); q^{-1} modulo (2q-1) is 2. A complete adaptive shortcut.
struct Joint { U c,Q0,T0,count; V l,h; bool byq; };
void joint_run(U A,U B,int r,const Joint& z){
 U c=z.c, m=(A&1)?2:4, qm=m*B, tm=m*c*A;
 st.jointnodes++; st.jointc+=z.count;
 if(!z.byq){for(U j=0;j<z.count;j++){st.jointj++;known(A,B,c,r,z.Q0+qm*j);}return;}
 for(size_t i=li(z.l),e=ui(z.h);i<e;i++){
  V q=P[i],t=2*q-1;if(!comp(A,B,q)||gcd(c,U(t))!=1)continue;
  st.jointq++;
  // Inverse mod q and t: mB and mcA are coprime to the respective moduli.
  U a=mm((q-z.Q0%q)%q,inv(qm,q),q),b=mm((t-z.T0%t)%t,inv(tm,t),t);
  U jt=a+U(q)*(2*((b+t-a%t)%t)%t),step=U(q)*t;
  assert(jt<step);
  // All remaining primes exceed q, so Q>q^r (distinct ordered primes).
  U minq=pw(q,r)+1;
  U jl=minq<=z.Q0?0:cd(minq-z.Q0,qm);
  jt=first(jt,step,jl);
  for(U j=jt;j<z.count;j+=step){
   U Q=z.Q0+qm*j,T=z.T0+tm*j;
   assert(Q%q==0&&T%t==0&&c*A*Q==B*T+1);
   st.jointj++;
   ps.push_back(q);known(A*q,B*t,c,r-1,Q/q);ps.pop_back();
  }
 }
}
''' + s[pos:]
# modify generic transform threshold to bypass fixed c if strong direct shortcut is possible
old='if(A>1){U tl=max(R,cd(L*A*Q-1,B)),th=min(pw(2*U(t)-1,r),(H*A*qmax-1)/B);if(tl>th)return;U count=(th-tl)/tmod(A)+1;'
new='''if(A>1 && r>=3 && (H-L)/step<=8){
 // Cheap joint-lattice shortcut before the generic transform or expensive child bounds.
 // Do not require the exact sharp product lower bound here; the interval is a superset.
 vector<Joint> jp; bool all=true;
 U tmax=pw(2*U(t)-1,r);
 for(U c=L;c<=H;c+=step){if(!cok(c))continue;
  U D=(B<<r)-c*A;
  U l=max<U>(P[fi],(B<<(r-1))/D+1),h=min<U>(cp,(r*(B<<(r-1))-1)/D);
  if(l>h)continue;assert(h<=cap);
  U qhi=min(envelope(A,B,c,M,R0,qmax),(B*tmax+1)/(c*A));
  U qlo=max(Q,cd(B*R+1,c*A));
  if(qlo>qhi)continue;
  U qm=pmod(A,B),q0=first(qres(A,B,c),qm,qlo);if(q0>qhi)continue;
  U count=(qhi-q0)/qm+1;
  U T0=(c*A*q0-1)/B;assert(B*T0+1==c*A*q0&&T0%8==(2*(q0%4)+7)%8);
  size_t npr=ui(V(h))-li(V(l));
  // Direct known-Q search or CRT intersections across the smallest-prime interval.
  // Thresholds affect runtime only; if wide, retain inherited complete DFS.
  bool byq=false;
  if(count>128){
   if(npr==0)continue;
   U denom=l*(2*l-1);
   if(npr<=1024 && count>=8*npr && count/denom<=16)byq=true;
   else if(count<=2048 && count<=U(npr)*2)byq=false;
   else{all=false;break;}
  }
  jp.push_back({c,q0,T0,count,V(l),V(h),byq});
 }
 if(all){for(const auto& z:jp)joint_run(A,B,r,z);return;}
 }
 if(A>1){U tl=max(R,cd(L*A*Q-1,B)),th=min(pw(2*U(t)-1,r),(H*A*qmax-1)/B);if(tl>th)return;U count=(th-tl)/tmod(A)+1;'''
assert old in s;s=s.replace(old,new)
# Add optional p2..p3 restrictions and quotient range, disjoint first-three group output
s=s.replace('int k;\nthread_local', 'int k; unsigned p2min=2,p2max=UINT32_MAX,p3min=2,p3max=UINT32_MAX; U cmin=0,cmax=~U(0);\nthread_local')
s=s.replace('assert(argc>=4&&argc<=7);', 'assert(argc>=4&&argc<=13);')
s=s.replace('if(argc>=7)pmax=atoi(argv[6]);assert(', 'if(argc>=7)pmax=strtoul(argv[6],nullptr,10);if(argc>=8)p2min=strtoul(argv[7],nullptr,10);if(argc>=9)p2max=strtoul(argv[8],nullptr,10);if(argc>=10)p3min=strtoul(argv[9],nullptr,10);if(argc>=11)p3max=strtoul(argv[10],nullptr,10);if(argc>=12)cmin=parse(argv[11]);if(argc>=13)cmax=parse(argv[12]);assert(p2min<=p2max&&p3min<=p3max&&cmin<=cmax);assert(')
s=s.replace('if(ps.empty()&&(q<pmin||q>pmax))continue;', 'if(ps.empty()&&(q<pmin||q>pmax))continue;if(collecting&&ps.size()==1&&(q<p2min||q>p2max))continue;if(collecting&&ps.size()==2&&(q<p3min||q>p3max))continue;')
s=s.replace('dfs(1,1,K,0,LB[K],(U(1)<<K)-1,N);', 'dfs(1,1,K,0,max<U>(LB[K],cmin),min<U>((U(1)<<K)-1,cmax),N);')
# prevent direct early shortcut before prefix collection (even if k>=7 normally too wide)
s=s.replace('if(A>1 && r>=3 && (H-L)/step<=8)', 'if(!collecting && A>1 && r>=3 && (H-L)/step<=8)')
# generic old shortcuts before collection could otherwise complete non-allowed prefix; r>=5 and large N rarely, disable all when collecting
s=s.replace('if(A>1){U tl=', 'if(!collecting&&A>1){U tl=')
s=s.replace('if(A>1&&(r==2||(H-L)/step<=3))', 'if(!collecting&&A>1&&(r==2||(H-L)/step<=3))')
# Additional logging by first two primes, allowing complete independent partial domains
s=s.replace('map<pair<int,unsigned>,V>todo;', 'map<pair<int,unsigned>,V>todo;map<tuple<int,unsigned,unsigned>,V>todo2;map<tuple<int,unsigned,unsigned>,V>hits2;')
s=s.replace('todo[{t.k,t.ps[0]}]++;}', 'todo[{t.k,t.ps[0]}]++;todo2[{t.k,t.ps[0],t.ps[1]}]++;}')
s=s.replace('part[key].add(st);if(--todo[key]==0)', 'part[key].add(st);auto key2=make_tuple(K,ps[0],ps[1]);hits2[key2]+=st.hits;if(--todo2[key2]==0)cout<<"PREFIX DONE k="<<K<<" p="<<ps[0]<<" p2="<<ps[1]<<" hits="<<hits2[key2]<<" sec="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;if(--todo[key]==0)')
# Sort hardest small primes last in order to get disjoint completed prefix ranges early
s=s.replace('return a.ps<b.ps;', 'if(a.ps[1]!=b.ps[1])return a.ps[1]>b.ps[1];return a.ps[2]>b.ps[2];')
# print initial prefix counts for completion coverage
s=s.replace('for(auto [key,v]:todo)cerr<<', 'for(auto [key,v]:todo2)cerr<<"PREFIX k="<<get<0>(key)<<" p="<<get<1>(key)<<" p2="<<get<2>(key)<<" tasks="<<v<<endl;for(auto [key,v]:todo)cerr<<')
Path('joint.cpp').write_text(s)
