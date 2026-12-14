from pathlib import Path
s=Path('wide14c.cpp').read_text()
s=s.replace('void visit(){S B;for(int x:b)B.set(x);leaf(B,r);}', '''void visit(){if(dc[1]<7)return;for(int i=0;i<r;i++)if(dc[shapeDs[i]]>dc[1])return;S B;for(int x:b)B.set(x);leaf(B,r);}''')
s=s.replace('if(k==N){visit();return;}\n int cand', '''if(dc[1]+N-k<7)return;for(int i=0;i<r;i++)if(dc[shapeDs[i]]>dc[1]+N-k)return;
 if(k==N){visit();return;}
 // The first point is a run start, so p-1 is not occupied. Every
 // additional point can add at most one step-one edge.
 if(dc[1]+N-k==7){int x=last+1;if(x<p-1&&addpoint(k,x,false)){dfs(k+1,x,false);poppoint(k);}return;}
 int cand''')
s=s.replace('for(int x=last+1;x<p;x++)if(!have[x])cand[cnt++]=x;', 'for(int x=last+1;x<p-1;x++)if(!have[x])cand[cnt++]=x;')
s=s.replace('if(x>last&&!have[x]&&hits[x]>=need)cand[cnt++]=x;', 'if(x>last&&x<p-1&&!have[x]&&hits[x]>=need)cand[cnt++]=x;')
a='''void seedpairs(int k,int last){if(k==4){dfs(8,1,true);return;}for(int t=last+1;t<=p-2;t++){if(!addpoint(2*k,t,true))continue;if(addpoint(2*k+1,t+1,true)){seedpairs(k+1,t);poppoint(2*k+1);}poppoint(2*k);}}'''
b='''// If the maximal step has no triple, at least seven repeated pairs
// forces exactly seven disjoint runs of length two. Normalize a run start
// to zero and add the other six pairs in increasing order.
void seedpairs(int k,int last){nNodes++;freeNodes++;if(k==7){visit();return;}
 for(int t=last+3;t<=p-3-3*(6-k);t++){
  if(!addpoint(2*k,t,false))continue;if(addpoint(2*k+1,t+1,false)){seedpairs(k+1,t);poppoint(2*k+1);}poppoint(2*k);
 }}'''
assert a in s;s=s.replace(a,b)
s=s.replace('assert(b2(N)>3*Rmax);assert(addpoint(0,0,true)&&addpoint(1,1,true));seedpairs(1,1);','assert(p>=89);assert(addpoint(0,0,false)&&addpoint(1,1,false));seedpairs(1,0);')
s=s.replace('p>=43&&p<MAXP','p>=89&&p<MAXP')
Path('wide14d.cpp').write_text(s)
